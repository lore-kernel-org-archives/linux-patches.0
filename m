Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913209;
	b=xYouPVs1BOgzK/VvU9v0J5FU2HUVV/qIyWQ0uBWEO99gpLzjE9crXvL4J+7sbrVbFEYG
	 y1xCdFAJhuP5TANgEdxEuucKU/7JUzq/VdKeEChw93L33tl11Fr+TuJQPNmoutzpRusIm
	 1/V9NUM9m7lVSF9CntC4r+0fQuxSslLPET0HhScSlYsLjTfPkherX8Oedr/2SqrgN0B5q
	 GYWwXkp62gGi32moAu3JU+OO2bYtCphlBmkjvgU8LpjwNOcRtlCNsJvSiJZRvu+LMLXH2
	 6ExDDJ7RYkm0URuMSMNgpNzpO36ybTfwNsAyXPud25mb0T94uhvxHsey/bHteL9Ml/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mlis6rr9J2xzLRGwR+7KJS5MBSqftqL8t6aaw5d4pW8=;
	b=Bvq8vVJghvZ5o2L7PBhX5dGQWhmTPwgKbfgQw4FZIoh3rOs9MfkQOmVcKmfHd0G8or+9
	 YPe80MG9vpM0i6MbdrrXGqn8+AQjgNxoRyfs/MJikn3M8iFjOkvGTsjCT3wq2f87dHGn4
	 7D/n9PrUCG1oAsfJXnkwOKoVzr2NQyAiFhLZtFV1Y8rwCjgQqYhcHYY1Cgy0A6xptYICK
	 1VJfr8/OUh/CXIDoavz1d/leUYoPpmb1Zsr3dhxCJonisobR2e1X2i77i4ZVN0s0NSEdx
	 kICWWhprc6gpvmFPZ2bt2lUOUMB0pH1LjdknLNuLZ+yDPAYBqgPVln0y5wdHj3tQcqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Em8I51vI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA3E606A31A;
	Thu, 10 Dec 2026 14:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Em8I51vI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77CD91F00936;
	Thu, 10 Dec 2026 14:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913209;
	bh=Mlis6rr9J2xzLRGwR+7KJS5MBSqftqL8t6aaw5d4pW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Em8I51vIZHRaN/Gl1P2FEYerQ7AjbtYSOrv6GT73x2rm7+ptO6tUYLKCGV1Hxt8Sk
	 dqNhtORu7G734kW3wFuFf7k5JAtSBgCcagOUr7Gqdlb04Vht1L54zhH5e5ohmRiWcH
	 G1QXTelSIRvOzdSXjJyV4rxwv9x1fYqQbdavOb4s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 430/588] arm64: cpufeature: Remove Cortex-X4 from the BBML3 allow list
Date: Thu, 10 Dec 2026 14:38:22 +0100
Message-ID: <20261210134042.879494431@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Ryan Roberts <ryan.roberts@arm.com>

[ Upstream commit c6ba16d8157b05e0a05b773422f5d3c5941e22de ]

Cortex-X4 erratum 3043263 can cause a load or store to livelock when
mapping size changes without break-before-make or when contiguous hints
are programmed inconsistently.

The erratum was previously reported as fixed in r0p3. On that basis,
commit 5aa4b625762e ("arm64: Add BBM Level 2 cpu feature") added
Cortex-X4 from r0p3.

The updated Cortex-X4 SDEN v13, dated 18 June 2026, lists r0p0, r0p1,
r0p2 and r0p3 as affected and the erratum as open.

Remove the entry so Cortex-X4 observes break-before-make, and record the
workaround in the silicon errata registry.

Fixes: 5aa4b625762e ("arm64: Add BBM Level 2 cpu feature")
Cc: stable@vger.kernel.org
Link: https://support.arm.com/documentation/109148/13-0/?lang=en
Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 Documentation/arch/arm64/silicon-errata.rst | 2 ++
 arch/arm64/kernel/cpufeature.c              | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/arch/arm64/silicon-errata.rst b/Documentation/arch/arm64/silicon-errata.rst
index 8bcfbe3b15f79..fb9bc2a710a67 100644
--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -200,6 +200,8 @@ stable kernels.
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-X3       | #4193786        | ARM64_ERRATUM_4118414       |
 +----------------+-----------------+-----------------+-----------------------------+
+| ARM            | Cortex-X4       | #3043263        | N/A                         |
++----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-X4       | #3194386        | ARM64_ERRATUM_3194386       |
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-X4       | #4118414        | ARM64_ERRATUM_4118414       |
diff --git a/arch/arm64/kernel/cpufeature.c b/arch/arm64/kernel/cpufeature.c
index a2e8647a29816..563194c61adc7 100644
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2139,7 +2139,6 @@ bool cpu_supports_bbml2_noabort(void)
 	 * TLB conflict aborts for BBML2 mapping granularity changes.
 	 */
 	static const struct midr_range supports_bbml2_noabort_list[] = {
-		MIDR_REV_RANGE(MIDR_CORTEX_X4, 0, 3, 0xf),
 		MIDR_ALL_VERSIONS(MIDR_NVIDIA_OLYMPUS),
 		MIDR_ALL_VERSIONS(MIDR_AMPERE1),
 		MIDR_ALL_VERSIONS(MIDR_AMPERE1A),
-- 
2.53.0



