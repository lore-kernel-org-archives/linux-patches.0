Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435687;
	b=HOqc/vJ4OsHwmdjXeenwwYO0BbuIHjnOCzWCzoChNuRjqfIh/swMrQizdWfdr4VnJjN6
	 7rw0pdPTvJdCVyrkWaaAJnEUgZtMgrN2wpTmqChCnzsUwzIqhXOWYLguYa1JPeHpgvE4Q
	 ll82GA8J9MtX7JuMN5O5gLpVbSfhBuse4DSBRZyHxKA8cl5DvnGhHN13HdfFKSKqTm45b
	 b59vEHD+bE1hz0GFereFqOGjwrU65DqY/Eb+mLZxzGabol34XeUFT532TuJBy4rvK113q
	 v+XYabfzRy1Q7eRbB97ppT0ClK6yDcc8iyqcGvYOFT5ZfqQlInv/lr4Ay08ytX0e4iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aW2jahtkWWCoMAulSG7bZT7JWrwcPdZMRCdAnXo/dE8=;
	b=006EqeupM5yrtTnOctwVN2YKZZ07/XbsooBv1EfyFd0Sp3h/bnqhuheYQ2wrvohp/uMi
	 UxLPEHOpr3yHUGp79xK4KVSCU4v2XagwfBt46ESTXZJiYpHE/ZlwOcJQcRTnWpHMHKLlf
	 ATQFCW18aiXLS4eLfUL/HaCsTKbTnInSc07ggh2wdC6V7G0vc0QGA94Pht1l9K4VcUrKD
	 1PggJO4FJQs0C1yaLg3xZv3+ev9SFsQ/m6CIw2FVFy1Mt2gw5N5oUpVfxKgihHhUJwXNE
	 NApvssZI7ZqPlok7+SgT1K70uuQJlSKInljtif3MhTGxmqxukEdNnm1BdpdNgV9FFFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=co9DdMfR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11528606A31D;
	Wed, 16 Dec 2026 15:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=co9DdMfR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 657071F00936;
	Wed, 16 Dec 2026 15:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435686;
	bh=aW2jahtkWWCoMAulSG7bZT7JWrwcPdZMRCdAnXo/dE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=co9DdMfROHD8ZJPmS8mHPxVqz1fLvN6CTLh7IidH7cAU5e1PMrRI6zT5pthtabgl5
	 aa9Wcc6gajsMsRY1uoW2yrWGd0jCUJoV8ZXZO5gH61GjvR41vJkmrLMMUH3dZS8dBr
	 29+KBcufjsldrwNPMAXYKszGMxN0R9YrOz+QMOFw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0789/1124] cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported
Date: Wed, 16 Dec 2026 15:48:50 +0100
Message-ID: <20261216145402.583436679@linuxfoundation.org>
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
@@ -160,10 +160,12 @@ static int psci_cpuidle_domain_probe(str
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


