import React from 'react';
import { AppRenderer } from '@mcp-ui/client';
import { BookOpen, Users, PenTool, Globe, Clock, Settings } from 'lucide-react';

/**
 * Main Dashboard Component for Webnovel Agent
 * Provides overview of novel projects and quick access to all features
 */
export const NovelDashboard = () => {
  return (
    <div className="novel-dashboard min-h-screen bg-gray-50">
      {/* Header */}
      <header className="bg-white shadow-sm border-b">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex justify-between items-center py-4">
            <div className="flex items-center space-x-3">
              <BookOpen className="h-8 w-8 text-indigo-600" />
              <h1 className="text-2xl font-bold text-gray-900">Webnovel Agent</h1>
            </div>
            <div className="flex items-center space-x-4">
              <button className="p-2 text-gray-500 hover:text-gray-700">
                <Settings className="h-5 w-5" />
              </button>
            </div>
          </div>
        </div>
      </header>

      {/* Main Content */}
      <main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        {/* Stats Overview */}
        <div className="grid grid-cols-1 md:grid-cols-4 gap-6 mb-8">
          <StatCard
            title="Projects"
            value="3"
            icon={BookOpen}
            color="bg-blue-500"
          />
          <StatCard
            title="Characters"
            value="24"
            icon={Users}
            color="bg-green-500"
          />
          <StatCard
            title="Chapters"
            value="67"
            icon={PenTool}
            color="bg-purple-500"
          />
          <StatCard
            title="Word Count"
            value="125.4K"
            icon={Clock}
            color="bg-orange-500"
          />
        </div>

        {/* Quick Actions */}
        <div className="bg-white rounded-lg shadow-sm p-6 mb-8">
          <h2 className="text-lg font-semibold text-gray-900 mb-4">Quick Actions</h2>
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-4">
            <ActionButton
              title="New Project"
              description="Start a new novel project"
              icon={BookOpen}
              tool="create_project"
            />
            <ActionButton
              title="Create Character"
              description="Design a new character"
              icon={Users}
              tool="create_character"
            />
            <ActionButton
              title="Write Chapter"
              description="AI-assisted chapter writing"
              icon={PenTool}
              tool="write_chapter"
            />
            <ActionButton
              title="World Building"
              description="Expand your fictional world"
              icon={Globe}
              tool="world_building"
            />
          </div>
        </div>

        {/* Recent Projects */}
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
          <div className="bg-white rounded-lg shadow-sm p-6">
            <h2 className="text-lg font-semibold text-gray-900 mb-4">Recent Projects</h2>
            <div className="space-y-4">
              <ProjectCard
                title="The Last Dragon"
                genre="Fantasy"
                progress={65}
                lastModified="2 hours ago"
              />
              <ProjectCard
                title="Silicon Hearts"
                genre="Sci-Fi Romance"
                progress={32}
                lastModified="1 day ago"
              />
              <ProjectCard
                title="Murder in the Manor"
                genre="Mystery"
                progress={89}
                lastModified="3 days ago"
              />
            </div>
          </div>

          <div className="bg-white rounded-lg shadow-sm p-6">
            <h2 className="text-lg font-semibold text-gray-900 mb-4">Recent Activity</h2>
            <div className="space-y-3">
              <ActivityItem
                action="Created character"
                target="Elena Starweaver"
                project="The Last Dragon"
                time="2 hours ago"
              />
              <ActivityItem
                action="Wrote chapter"
                target="Chapter 14: The Revelation"
                project="The Last Dragon"
                time="4 hours ago"
              />
              <ActivityItem
                action="Updated timeline"
                target="Added plot point"
                project="Silicon Hearts"
                time="1 day ago"
              />
              <ActivityItem
                action="Created location"
                target="Crystal Caverns"
                project="The Last Dragon"
                time="2 days ago"
              />
            </div>
          </div>
        </div>
      </main>
    </div>
  );
};

// Stat Card Component
const StatCard = ({ title, value, icon: Icon, color }) => (
  <div className="bg-white rounded-lg shadow-sm p-6">
    <div className="flex items-center">
      <div className={`${color} rounded-lg p-3 mr-4`}>
        <Icon className="h-6 w-6 text-white" />
      </div>
      <div>
        <p className="text-sm font-medium text-gray-600">{title}</p>
        <p className="text-2xl font-bold text-gray-900">{value}</p>
      </div>
    </div>
  </div>
);

// Action Button Component
const ActionButton = ({ title, description, icon: Icon, tool }) => (
  <button
    className="p-4 border border-gray-200 rounded-lg hover:bg-gray-50 transition-colors text-left"
    onClick={() => {
      // Trigger MCP tool call
      window.parent.postMessage({
        type: 'tool',
        payload: {
          toolName: tool,
          params: {}
        }
      }, '*');
    }}
  >
    <div className="flex items-center mb-2">
      <Icon className="h-5 w-5 text-indigo-600 mr-2" />
      <h3 className="font-medium text-gray-900">{title}</h3>
    </div>
    <p className="text-sm text-gray-600">{description}</p>
  </button>
);

// Project Card Component
const ProjectCard = ({ title, genre, progress, lastModified }) => (
  <div className="border border-gray-200 rounded-lg p-4 hover:bg-gray-50 transition-colors cursor-pointer">
    <div className="flex justify-between items-start mb-2">
      <h3 className="font-medium text-gray-900">{title}</h3>
      <span className="text-xs bg-gray-100 text-gray-800 px-2 py-1 rounded">{genre}</span>
    </div>
    <div className="mb-2">
      <div className="flex justify-between text-sm text-gray-600 mb-1">
        <span>Progress</span>
        <span>{progress}%</span>
      </div>
      <div className="w-full bg-gray-200 rounded-full h-2">
        <div
          className="bg-indigo-600 h-2 rounded-full"
          style={{ width: `${progress}%` }}
        />
      </div>
    </div>
    <p className="text-xs text-gray-500">Last modified {lastModified}</p>
  </div>
);

// Activity Item Component
const ActivityItem = ({ action, target, project, time }) => (
  <div className="flex items-start space-x-3">
    <div className="w-2 h-2 bg-indigo-600 rounded-full mt-2"></div>
    <div className="flex-1">
      <p className="text-sm text-gray-900">
        <span className="font-medium">{action}</span> {target}
      </p>
      <p className="text-xs text-gray-500">{project} • {time}</p>
    </div>
  </div>
);

export default NovelDashboard;
