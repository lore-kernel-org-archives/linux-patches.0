Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441918;
	b=1t99mApHIB6+pHBe/tGC3Yxab0D9MQtmIsR2BFAeShzduyp1WR6iKzAjEPGn53aAPNoL
	 Q1AdGhNRCU8qo81MPvzmLSpjHqPSkRotHMeBukxFgNglN6x9u3+adUKIYeOw12nDVjtN0
	 knj+z8V1RhGw6OmnWAZoIFv1gqmUlBS8Oh5CqfNqvnuk58Rafp5WgSID5RJ7+KjPfx82u
	 y2UL1kD0DkPW3L+WaJPkzd1pNs+ttxN5cMYJfWsFHQlE6ACiRluCgoYX4AXtHwpQTzLkF
	 6ZV1yRGZ3vMSpDhWP7y/AWNEPmRB25VzsRfDjV2irxmtH7U3bacJAoXp0MfEz9xyZwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kt9e06/bNAKleG/ellOCi83dAi262k02weAMzigJLEM=;
	b=aZBQyWDMHPSGg4EXsXvaR1wnVDfvDHHRQS5xDG0ZqiN2E7kqKkdHj6hwYuSYI/gVnPQT
	 1qY0qcRlNA5Qx8q2CQ5mHNQaUCS4Zg0Kbt9Z52YK3Lt3F1p55yy8YeS1IlvXYJQczjXo4
	 5cUxCymfh/TUnt7JH8tJbpjOMWoIm7tj5ESmTK8Y9iAYsVmvVCw0Od9ANmXiBOzrXG9kT
	 ZfJPzy9je5jYyjA1ZrRb6uEv/x0YLVuppqj3c5TEem34UvHsMJa8IXqSxDIt1F1XJmPWI
	 XXQfnAi8jdNWsO2MUpHKqGRoHDU/mJN0UHRDETsUQ2cIUHddIIVCtaZarg19JWEP76w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mOsIDgph;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C53606A321;
	Wed, 16 Dec 2026 17:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mOsIDgph
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F1B31F01562;
	Wed, 16 Dec 2026 17:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441918;
	bh=kt9e06/bNAKleG/ellOCi83dAi262k02weAMzigJLEM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mOsIDgphUjRSEi+v4makroErw26XT6YuZt4YfhAQJNvTVHInYAOvlmOQlYFNKndk5
	 T6Z4C1lpsBQInGE1T5TbuAoYlucVT7Z0yM0yeRSziFf34JamIrEOEERXECs2uUybxI
	 X3ePBO8VQ0zLtxLT11GmUjKlX/ZrMtc/O+k0Yqpg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 588/747] cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported
Date: Wed, 16 Dec 2026 15:50:58 +0100
Message-ID: <20261216145321.508244651@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Patrick Delaunay <patrick.delaunay@foss.st.com>

commit 6cb66a7c4897f5011b954c7ed15ffa43c9a49bf9 upstream.

The PSCI cpuidle domain probe calls psci_set_osi_mode(use_osi) after
creating the power domains. When OSI is unsupported, this still calls
SET_SUSPEND_MODE to select platform-coordinated mode. Firmware that
does not implement this optional function may return NOT_SUPPORTED,
causing the probe to fail with -EOPNOTSUPP.

When OSI is unsupported, the PSCI specification allows the OS to assume
platform-coordinated mode. Skip the call in that case, and request OSI
mode only when psci_has_osi_support() is true.

Fixes: 12acb348fa45 ("cpuidle: psci: Move enabling OSI mode after power domains creation")
Cc: stable@vger.kernel.org
Signed-off-by: Patrick Delaunay <patrick.delaunay@foss.st.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/cpuidle/cpuidle-psci-domain.c |   10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

--- a/drivers/cpuidle/cpuidle-psci-domain.c
+++ b/drivers/cpuidle/cpuidle-psci-domain.c
@@ -172,10 +172,12 @@ static int psci_cpuidle_domain_probe(str
 	if (ret)
 		goto remove_pd;
 
-	/* let's try to enable OSI. */
-	ret = psci_set_osi_mode(use_osi);
-	if (ret)
-		goto remove_pd;
+	if (use_osi) {
+		/* let's try to enable OSI. */
+		ret = psci_set_osi_mode(true);
+		if (ret)
+			goto remove_pd;
+	}
 
 	pr_info("Initialized CPU PM domain topology using %s mode\n",
 		use_osi ? "OSI" : "PC");


