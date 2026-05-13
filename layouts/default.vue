<template>
  <div>
    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark fixed-top">
      <div class="container">
        <NuxtLink class="navbar-brand" to="/"><img src="https://moronproject.com/static/images/moron.jpg" alt="logo" height="75" width="125"/></NuxtLink>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarResponsive"
                aria-controls="navbarResponsive" aria-expanded="false" aria-label="Toggle navigation">
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarResponsive">
          <ul class="navbar-nav ml-auto">
            <li class="nav-item">
              <NuxtLink class="nav-link" to="/">Home</NuxtLink>
            </li>
            <li class="nav-item">
              <NuxtLink class="nav-link" to="/services">Services</NuxtLink>
            </li>
            <li class="nav-item">
              <NuxtLink class="nav-link" to="/resume">Resume</NuxtLink>
            </li>
            <li class="nav-item">
              <NuxtLink class="nav-link" to="/about">About</NuxtLink>
            </li>
            <li class="nav-item">
              <NuxtLink class="nav-link" to="/contact">Contact</NuxtLink>
            </li>
          </ul>
        </div>
      </div>
    </nav>

    <!-- Header -->
    <header class="py-5 mb-5" style="background-color: #000080">
      <div class="container h-100">
        <div class="row h-100 align-items-center">
          <div class="col-lg-12">
            <h1 class="display-4 text-white mt-5 mb-2">Moron Computer Services</h1>
          </div>
        </div>
      </div>
    </header>

    <!-- Page Content -->
    <div class="container h-100">
      <slot />
    </div>

    <!-- Footer -->
    <footer class="py-5 bg-dark">
      <div class="container">
        <div class="row">
          <div class="col text-center">
            <RandomQuote />
          </div>
        </div>
        <div class="row">
          <div class="col text-center">
            <p class="m-0 text-white">Copyright &copy; Moron Computer Services {{ new Date().getFullYear() }}</p>
          </div>
        </div>
      </div>
    </footer>
  </div>
</template>

<style scoped>
/* Bootstrap handles most of the styling, but we can keep layout specific tweaks if needed */
.fixed-top {
  position: fixed;
  top: 0;
  right: 0;
  left: 0;
  z-index: 1030;
}

body {
  padding-top: 56px;
}
</style>
