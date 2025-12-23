# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version 3.2.1

# School Management System

A Rails 8 application for managing schools, courses, batches, and student enrollments with role-based access.

## Features

- Three user roles: **Admin**, **School Admin**, **Student**
- Admin creates schools and manages everything
- School Admin manages their school's courses, batches, and enrollment requests
- Students request to join batches and view approved classmates + progress
- Clean Bootstrap UI
- Nested resources: schools → courses → batches → enrollments
- JSON API (v1)

## Setup

bundle install
rails db:create db:migrate db:seed
rails server