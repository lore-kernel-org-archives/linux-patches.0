Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380809;
	b=qRZfzf1LPhbDzLvqQAGRqm9FUL0QVhLcxcsDlDjKvejaIAZQTXl8HnsrrAd7sXBJMh8+
	 AG7vNpcxjMyoeITdw1JRzzleBaXZYFgreTmPkOtSoKD95Ui3t6dBIvn057N4o77hGs4MW
	 CmSwC6XNya7ibQ6fLN43ySPwU3298dcb6QqLjor4sLSGCFJltuul/oXx9FoSVKyUV2B9t
	 r7uR//LhB2D3Txqnwrc8Wrw887Kdi0OwBD5oCdY5Sm9ibSbxfBM4XcO7eca5YEbgPjsVq
	 GVR324pKviGKTnNkwcG6zgWXqLPvVnYjL4+pEHIIo0OObw04WefcClGm8qh+0jNEWDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z1kMcF2rvBCRUinreypgUsXX4awYNnZrtha4jvb5EC8=;
	b=EmTuLU40bJKFK9GTQ2mV2g+ECc2z7E5Lbee3Gm4Ht/pKqnXarFOGlCILz1+QrlHlkL3D
	 cyGKGylWh9ND0DPO+CzD9gVmWL+/2b7/r8rXZzjd6ThlfziGjvo6uLf96x+b2VFzcWrz4
	 P93AXjESZh00MsPYtHLfAYHcnJFyOhTwUICpx1gR+e5ccMuofVtWHIgKA66bmgz7jP355
	 bVM0IuvqkRFNenXzGOpsJOsYjMhv7MPgrbH/jlKjCmicB2A08zL49qqqMb41lmctFzDz9
	 r+rzO4AkfKt/O6oet6ht+S21qSlUkjPavLGG50rqOIP5+f9Iov5xdDWSbYnIRUrh1+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KpDo4tY1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E859606A322;
	Fri,  4 Dec 2026 10:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KpDo4tY1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8251F00936;
	Fri,  4 Dec 2026 10:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380809;
	bh=Z1kMcF2rvBCRUinreypgUsXX4awYNnZrtha4jvb5EC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KpDo4tY1Wl/Zyn67rWuGAhBCznraLkXqviJeV9Y257l38PVpEPbxro+Cc3k66NQi1
	 jGExiaWO7keQaNn3yKuU+VPepiTnx59C9Vn9AE24XLvmV94WGUh2BrwXKkM5JmbpGN
	 xfxAtBN7QWZKi0bIMzKQwtBgHMhe0dgip1rcrA5w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ryan Roberts <ryan.roberts@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 7.3 432/742] arm64: cpufeature: Remove Cortex-X4 from the BBML3 allow list
Date: Fri,  4 Dec 2026 19:04:56 +0900
Message-ID: <20261204100646.582827128@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Ryan Roberts <ryan.roberts@arm.com>

commit c6ba16d8157b05e0a05b773422f5d3c5941e22de upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 Documentation/arch/arm64/silicon-errata.rst |    2 ++
 arch/arm64/kernel/cpufeature.c              |    1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

--- a/Documentation/arch/arm64/silicon-errata.rst
+++ b/Documentation/arch/arm64/silicon-errata.rst
@@ -206,6 +206,8 @@ stable kernels.
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-X3       | #4193786        | ARM64_ERRATUM_4118414       |
 +----------------+-----------------+-----------------+-----------------------------+
+| ARM            | Cortex-X4       | #3043263        | N/A                         |
++----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-X4       | #3194386        | ARM64_ERRATUM_3194386       |
 +----------------+-----------------+-----------------+-----------------------------+
 | ARM            | Cortex-X4       | #4118414        | ARM64_ERRATUM_4118414       |
--- a/arch/arm64/kernel/cpufeature.c
+++ b/arch/arm64/kernel/cpufeature.c
@@ -2163,7 +2163,6 @@ bool cpu_supports_bbml3(void)
 {
 	/* CPUs that support BBML3 but dont advertise through ID_AA64MMFR2_EL1 */
 	static const struct midr_range supports_bbml3_list[] = {
-		MIDR_REV_RANGE(MIDR_CORTEX_X4, 0, 3, 0xf),
 		MIDR_ALL_VERSIONS(MIDR_NVIDIA_OLYMPUS),
 		MIDR_ALL_VERSIONS(MIDR_AMPERE1),
 		MIDR_ALL_VERSIONS(MIDR_AMPERE1A),


