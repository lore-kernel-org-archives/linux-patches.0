Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438924;
	b=rhAvcePrLNeIBOor/JkoMoSPYkSYFn5nkx/kCOyY4WRH8GbXNxEaTtY8J03jYOTYcjOM
	 5ZFmGV+FkGwxH9ufDWO82pGxxt46W2f4lqlqzBjgq+T5GscTHIZ2K0WJVDv4iiUCvetup
	 VHltM7QsNri3gdv46fUjOtXpLd9BiBfcK6ViREiqWcOutuFMdyBVTOvAK0kD2n+GYOK00
	 18ZQ260I95blNZDANkMGjJuflil705oXBbSQCjzFxw4CGQqqxW2rQ8xpTErghne5GxDXM
	 9jm2ZVvFTES4SBWkrbOOU5kfI6g0ZC/Rrwh4pTkJMyMMCwUyLlkNMfnzl8bR1LC43Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438924;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AFo3v3XUe/qKEEPvOoa/vCnfQlsGSyqNaeKyLYAXz/o=;
	b=rcJ8edN1QaHFBGCEpJpeyOW92OPF7eOLKXhnJPiZszeWWKB66JFsVgY3ddeO3tjg4oYC
	 xE98tPh74iiFwt32J/aEaprYy46E32oAE1V4u0d0z78MNgo68VYcyWA+sPdXf/GgQ/9P/
	 k2xm3MrS/ZT32IQzoIa0sLf+QIRniew3sZFNEcNhoam5MEN8VPkkGAR+VGAS9mtXe1DGy
	 HeliwSxdMHFupPbXymmIOptwJ9BTO/nxSkUw1cx7zVtHfeqflsTiSi8IaSBqU0VuQVUz0
	 xkf7p7Xkjf8SfC4Y8W81U/2R4pmkA/yYRg1U4xgtz6a7Ev6+GctkgsCh0ric1DGxEjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0vDVjad+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2353C606A33C;
	Wed, 16 Dec 2026 16:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0vDVjad+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 752D41F0156A;
	Wed, 16 Dec 2026 16:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438924;
	bh=AFo3v3XUe/qKEEPvOoa/vCnfQlsGSyqNaeKyLYAXz/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0vDVjad+g7UfiefVy4pefy5TMprSIFABn2j9YafmSC3aAoMj+KBUkNgYVmhjMPY+H
	 yOLg0HVeFGmstzb7cC4eY6uJEPkR9B/J+syPcCFeCTXANtnVxTuMXzy/3uMRBmZFyO
	 3Btonc6fRwJTWPY5Aro8VWWSYh0SajyzcrF7ZFGU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Thierry Reding <treding@nvidia.com>
Subject: [PATCH 6.18 478/986] arm64: tegra: Override ethernet FIFO sizes on Tegra194
Date: Wed, 16 Dec 2026 15:45:37 +0100
Message-ID: <20261216145340.505473312@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -159,6 +159,9 @@
 			iommus = <&smmu TEGRA194_SID_EQOS>;
 			status = "disabled";
 
+			rx-fifo-depth = <36864>;
+			tx-fifo-depth = <36864>;
+
 			snps,write-requests = <1>;
 			snps,read-requests = <3>;
 			snps,burst-map = <0x7>;


