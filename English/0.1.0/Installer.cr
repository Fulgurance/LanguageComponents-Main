class Target < ISM::SemiVirtualSoftware

    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{Ism.settings.rootPath}/usr/lib/locale")

        usingGlibc = component("C-Library").uniqueDependencyIsEnabled("@ProgrammingTools-Main:Glibc")

        if usingGlibc
            if option("Britain")
                runLocaledefCommand("--no-archive -i en_GB -f UTF-8 #{builtSoftwareDirectoryPath}#{Ism.settings.rootPath}/usr/lib/locale/en_GB.utf8")
            end

            if option("USA")
                runLocaledefCommand("--no-archive -i en_US -f UTF-8 #{builtSoftwareDirectoryPath}#{Ism.settings.rootPath}/usr/lib/locale/en_US.utf8")
            end
        end
    end

end
