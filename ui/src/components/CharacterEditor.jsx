import React, { useState } from 'react';
import { User, Edit3, Save, X, Plus, Trash2 } from 'lucide-react';

/**
 * Character Editor Component
 * Interactive interface for creating and editing novel characters
 */
export const CharacterEditor = ({ characterId, onSave, onCancel }) => {
  const [character, setCharacter] = useState({
    name: '',
    age: '',
    gender: '',
    occupation: '',
    appearance: '',
    personality: '',
    background: '',
    relationships: '',
    role: '',
    notes: ''
  });

  const [isSaving, setIsSaving] = useState(false);

  const handleInputChange = (field, value) => {
    setCharacter(prev => ({
      ...prev,
      [field]: value
    }));
  };

  const handleSave = async () => {
    setIsSaving(true);
    try {
      // Trigger MCP tool call to save character
      window.parent.postMessage({
        type: 'tool',
        payload: {
          toolName: 'create_character',
          params: {
            name: character.name,
            age: character.age,
            gender: character.gender,
            occupation: character.occupation,
            appearance: character.appearance,
            personality: character.personality,
            background: character.background,
            relationships: character.relationships,
            role: character.role,
            notes: character.notes
          }
        }
      }, '*');

      if (onSave) onSave(character);
    } catch (error) {
      console.error('Error saving character:', error);
    } finally {
      setIsSaving(false);
    }
  };

  return (
    <div className="character-editor bg-white rounded-lg shadow-lg max-w-4xl mx-auto">
      {/* Header */}
      <div className="border-b px-6 py-4">
        <div className="flex items-center justify-between">
          <div className="flex items-center space-x-3">
            <User className="h-6 w-6 text-indigo-600" />
            <h2 className="text-xl font-semibold text-gray-900">
              {characterId ? 'Edit Character' : 'Create Character'}
            </h2>
          </div>
          <div className="flex items-center space-x-2">
            <button
              onClick={onCancel}
              className="p-2 text-gray-500 hover:text-gray-700"
            >
              <X className="h-5 w-5" />
            </button>
            <button
              onClick={handleSave}
              disabled={isSaving || !character.name}
              className="flex items-center space-x-2 px-4 py-2 bg-indigo-600 text-white rounded-lg hover:bg-indigo-700 disabled:opacity-50 disabled:cursor-not-allowed"
            >
              <Save className="h-4 w-4" />
              <span>{isSaving ? 'Saving...' : 'Save'}</span>
            </button>
          </div>
        </div>
      </div>

      {/* Form */}
      <div className="p-6">
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
          {/* Basic Information */}
          <div className="space-y-4">
            <h3 className="text-lg font-medium text-gray-900 flex items-center">
              <Edit3 className="h-5 w-5 mr-2" />
              Basic Information
            </h3>
            
            <FormField
              label="Name"
              value={character.name}
              onChange={(value) => handleInputChange('name', value)}
              required
            />
            
            <div className="grid grid-cols-2 gap-4">
              <FormField
                label="Age"
                value={character.age}
                onChange={(value) => handleInputChange('age', value)}
                placeholder="e.g., 25"
              />
              
              <FormField
                label="Gender"
                value={character.gender}
                onChange={(value) => handleInputChange('gender', value)}
                placeholder="e.g., Female, Male, Non-binary"
              />
            </div>
            
            <FormField
              label="Occupation"
              value={character.occupation}
              onChange={(value) => handleInputChange('occupation', value)}
              placeholder="e.g., Knight, Merchant, Student"
            />
          </div>

          {/* Physical Description */}
          <div className="space-y-4">
            <h3 className="text-lg font-medium text-gray-900">Physical Description</h3>
            
            <TextAreaField
              label="Appearance"
              value={character.appearance}
              onChange={(value) => handleInputChange('appearance', value)}
              placeholder="Describe the character's physical appearance, clothing style, notable features..."
              rows={4}
            />
          </div>

          {/* Personality */}
          <div className="space-y-4">
            <h3 className="text-lg font-medium text-gray-900">Personality</h3>
            
            <TextAreaField
              label="Personality Traits"
              value={character.personality}
              onChange={(value) => handleInputChange('personality', value)}
              placeholder="Key traits, strengths, weaknesses, fears, desires..."
              rows={4}
            />
          </div>

          {/* Background */}
          <div className="space-y-4">
            <h3 className="text-lg font-medium text-gray-900">Background</h3>
            
            <TextAreaField
              label="Background Story"
              value={character.background}
              onChange={(value) => handleInputChange('background', value)}
              placeholder="Childhood, education, major life events, current situation..."
              rows={4}
            />
          </div>

          {/* Relationships */}
          <div className="space-y-4">
            <h3 className="text-lg font-medium text-gray-900">Relationships</h3>
            
            <TextAreaField
              label="Relationships"
              value={character.relationships}
              onChange={(value) => handleInputChange('relationships', value)}
              placeholder="Family, friends, romantic interests, enemies..."
              rows={3}
            />
          </div>

          {/* Role in Story */}
          <div className="space-y-4">
            <h3 className="text-lg font-medium text-gray-900">Story Role</h3>
            
            <TextAreaField
              label="Role in Story"
              value={character.role}
              onChange={(value) => handleInputChange('role', value)}
              placeholder="Primary function, character arc, key relationships, growth journey..."
              rows={3}
            />
          </div>

          {/* Notes */}
          <div className="space-y-4 lg:col-span-2">
            <h3 className="text-lg font-medium text-gray-900">Additional Notes</h3>
            
            <TextAreaField
              label="Notes"
              value={character.notes}
              onChange={(value) => handleInputChange('notes', value)}
              placeholder="Any additional notes, ideas, or thoughts about this character..."
              rows={3}
            />
          </div>
        </div>
      </div>
    </div>
  );
};

// Form Field Component
const FormField = ({ label, value, onChange, placeholder, required = false }) => (
  <div>
    <label className="block text-sm font-medium text-gray-700 mb-1">
      {label}
      {required && <span className="text-red-500 ml-1">*</span>}
    </label>
    <input
      type="text"
      value={value}
      onChange={(e) => onChange(e.target.value)}
      placeholder={placeholder}
      required={required}
      className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500"
    />
  </div>
);

// Text Area Field Component
const TextAreaField = ({ label, value, onChange, placeholder, rows }) => (
  <div>
    <label className="block text-sm font-medium text-gray-700 mb-1">
      {label}
    </label>
    <textarea
      value={value}
      onChange={(e) => onChange(e.target.value)}
      placeholder={placeholder}
      rows={rows}
      className="w-full px-3 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-indigo-500 focus:border-indigo-500 resize-none"
    />
  </div>
);

export default CharacterEditor;
