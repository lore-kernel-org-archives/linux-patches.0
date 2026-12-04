Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379919;
	b=MX4DC5SXajAhMHCkXhXx3DzdEgzvdetqBW820EswDkCKLeEhueEo8VHNntuLVdfgpwsb
	 dL4i3+B/0RGB7hR9/jOqwUH05riikZGKYCVuZGAzNvE7EZ75dXLUjnYdTrfk0sIiOarYv
	 EyAkYXB9HsCFb5AWYRYkCM7a6Xqvrebu0bVDO288jNDeeo5vu1qTvlOdwsWezVGCU9/wZ
	 yGvsjJDt+rAD36k5RPZ8SLEks6IFXs2LWH80+6YR//TrdHYGzNOF6KI0d/NSc4TEkpoEC
	 eqDB9fqQpM6SvEgHAAMdqr4wO4LzUc1jB/092YLv4gDztvjt7Rw4prL2MGesqS/ovuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379919;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XUA/Kx1d3KQpnXXJgDT94PAzdFG6XlmCLVEPlzlelJs=;
	b=muk6hZwrwDMxGgrIwB2DFpSbdML/q1JYYgSfPfRt5JdMbABQSw7+lt+P8sScNFOW5WXA
	 ibNE9e5ViQGGi++EZY7SPG7+CIa41yGvec/5pSALpuMiUn9t1I6ar0CMJyQRl1md5s8fo
	 s+bcPQMUyY4i83T8XACwZW3j9ZTL5QLm+RdVqN2FZcEEnVDQcGz+6lj4oc8J4IglUd2CP
	 OsvB4ne2WlPlfn+OMXUGvJ2FuRyVMgMiNHBdc2T0t2DlJrEzCGKJqSyKLZVewZT462P8X
	 CoYUn9GnmaG3N0DnJ+8Pfb6k0SIhT/LOj/cx6LWK2xvdtKJMEVSnPqyL7uGTqy0TvmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YuIT66tK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFBC606A33A;
	Fri,  4 Dec 2026 10:25:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YuIT66tK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 594081F00931;
	Fri,  4 Dec 2026 10:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379919;
	bh=XUA/Kx1d3KQpnXXJgDT94PAzdFG6XlmCLVEPlzlelJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YuIT66tKEI6SOF4FnWbvwEDDdLxajPKbrzimCLbIh2zKm2MEgukyOtzvfxcjQArk9
	 +8GqPsVCx7emxBJabiqE6WUw6dcWXHuB8sChhc6IFDtoZtV52soyqfa9nZ90VVqjQe
	 VBdf8l1q3Vf38fSw4//cs1LjzFcJZ8MrkXmmJx6A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 050/742] firmware: arm_scmi: Update ARM_SCMI_HAVE_TRANSPORT rationale
Date: Fri,  4 Dec 2026 18:58:34 +0900
Message-ID: <20261204100636.405446471@linuxfoundation.org>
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

From: Geert Uytterhoeven <geert+renesas@glider.be>

[ Upstream commit e637b774416775d09540070ceecf972c59070d90 ]

Not enabling any transports no longer breaks the build.

Fixes: c0397c85b53d0bc6 ("firmware: arm_scmi: Use WARN_ON() to check configured transports")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Link: https://patch.msgid.link/48c4bed8036dcb55f554f513ce2ae61807c5677d.1790684637.git.geert+renesas@glider.be
Signed-off-by: Sudeep Holla <sudeep.holla@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/arm_scmi/transports/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firmware/arm_scmi/transports/Kconfig b/drivers/firmware/arm_scmi/transports/Kconfig
index 57eccf316e26b..66b10f511827c 100644
--- a/drivers/firmware/arm_scmi/transports/Kconfig
+++ b/drivers/firmware/arm_scmi/transports/Kconfig
@@ -5,7 +5,7 @@ config ARM_SCMI_HAVE_TRANSPORT
 	bool
 	help
 	  This declares whether at least one SCMI transport has been configured.
-	  Used to trigger a build bug when trying to build SCMI without any
+	  Used to trigger a runtime warning when enabling SCMI without any
 	  configured transport.
 
 config ARM_SCMI_HAVE_SHMEM
-- 
2.53.0



