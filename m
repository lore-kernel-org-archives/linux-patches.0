Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435059;
	b=4wWNZMNwKpLwlTOpLB2zkI2C8SDOXGgY6faQ+59bU+VqzWVbNqX4GRQ1DKoiLUYxkNUi
	 eYfJ8/FQ39/MLcIRqdskSfFxc4Uke/WiTnDQLo6yNryn8hY2qTArwI9IZGsI/5KGPwsCV
	 Mo8wtKMZ0cdeirxabWHUHhwqCsVMmft66PAop8pdOFTd8JP9z/Ifz3ijE0sC7nvl/NXUz
	 3i+Hlgis18PbXfPIl9FTn2x87yVaCMU60CiPkaJqhntTw/iC0wFUKeCHKFTVEuXnC/B7T
	 xaBQDyVO6RXI2R45BMvyvR35t9BRy9V8eRhbjRZXP0NnxYAML7/JBkb3cwn3QNEJ9ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435059;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VBTt85eSmG/CsaDgqQ/4QmVS50gNapR8Bc4nNEWjB0A=;
	b=hIEidt0u5Uwxw6uk3KbqjAcOaCvzVIGWISTnz6F3mUUPmhUgtfT0BHMuGJs+dMUPw4Je
	 EXST8o2vB+MkJw1s3zRRKmD29p6ATB3XBg0YoMNGbflOaOuGd6o6N7e3mCHmvSqrOpZhg
	 2Sk/LTggkNeHUt6IHE2a27Yk4mJI2TgQLAWpWO5cHlnnNaPZvJ0Ky0InopNihMhJQhHtR
	 wHV9mNfAgdlfHQY587HVKSFSd7IRYtteDUSGaqT4fv7SVW9EpHEPt7K8ciE1tUzcMLGte
	 9aygSPOjn+R3bB21t+N4yddREaZO2/68iCD3GhXEncOzRFpLpRlHog8KLCWYqC8+qAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Fc3X/7sb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE2A606A31D;
	Wed, 16 Dec 2026 15:30:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fc3X/7sb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D478A1F00936;
	Wed, 16 Dec 2026 15:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435059;
	bh=VBTt85eSmG/CsaDgqQ/4QmVS50gNapR8Bc4nNEWjB0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fc3X/7sb464fzb1SoAW0RLXG9rg2nkMaaTNzSZeDLp5ZsIapcM58N58GQgPm+uk34
	 BYfsnsM5gSheq8OkOqw1HAdvyTZWv6a3Dt9YQ1kO5d/+hZqwhtHJSC+Y8yW1zQjtul
	 2mhP0yb5cWxKhLnjEFwOErioE1+RzV1AysmhFaE8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH 7.3 0564/1124] arm64: tegra: Override ethernet FIFO sizes on Tegra194
Date: Wed, 16 Dec 2026 15:45:05 +0100
Message-ID: <20261216145356.670685052@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mikko Perttunen <mperttunen@nvidia.com>

commit 8ba5d858f3477d70ac5da09b7b887e79f5fa6cea upstream.

The eqos ethernet device on Tegra194 has 36KiB of each of RX and TX FIFO
memory. The hardware registers that report the sizes to the driver only
work in powers of two, and are rounding up to 64KiB, causing
intermittent network hangs.

Fix this by overriding the FIFO sizes to 36KiB here in the device tree.

Fixes: f89b58ce71a9 ("arm64: tegra: Add ethernet controller on Tegra194")
Cc: stable@vger.kernel.org
Signed-off-by: Mikko Perttunen <mperttunen@nvidia.com>
Signed-off-by: Thierry Reding <treding@nvidia.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/boot/dts/nvidia/tegra194.dtsi |    3 +++
 1 file changed, 3 insertions(+)

--- a/arch/arm64/boot/dts/nvidia/tegra194.dtsi
+++ b/arch/arm64/boot/dts/nvidia/tegra194.dtsi
@@ -156,6 +156,9 @@
 			iommus = <&smmu TEGRA194_SID_EQOS>;
 			status = "disabled";
 
+			rx-fifo-depth = <36864>;
+			tx-fifo-depth = <36864>;
+
 			snps,write-requests = <1>;
 			snps,read-requests = <3>;
 			snps,burst-map = <0x7>;


