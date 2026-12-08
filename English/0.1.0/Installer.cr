class Target < ISM::SemiVirtualSoftware

    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{Ism.settings.rootPath}/usr/lib/locale")

        usingGlibc = component("C-Library").uniqueDependencyIsEnabled("@ProgrammingTools-Main:Glibc")

        if usingGlibc
            if option("Britain")
                runLocaledefCommand("--no-archive --prefix=#{builtSoftwareDirectoryPath}#{Ism.settings.rootPath} -i en_GB -f UTF-8 en_GB.UTF-8")
            end

            if option("USA")
                runLocaledefCommand("--no-archive --prefix=#{builtSoftwareDirectoryPath}#{Ism.settings.rootPath} -i en_US -f UTF-8 en_US.UTF-8")
            end
        end
    end

end
