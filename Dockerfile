# This is a multi-stage Dockerfile for the AmexLandingPage application.
# It uses the .NET SDK image as the base image and copies the application files into the container.
FROM mcr.microsoft.com/dotnet/sdk:10.0 as build
WORKDIR /src
COPY *.csproj .
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -o /app/publish

# Build the runtime image from the published output of the build stage.
FROM mcr.microsoft.com/dotnet/aspnet:10.0 as runtime
WORKDIR /app
COPY --from=build /app/publish .
ENV ASPNETCORE_URLS=http://+:5000
EXPOSE 5000
ENTRYPOINT ["dotnet", "AmexLandingPage.dll"]