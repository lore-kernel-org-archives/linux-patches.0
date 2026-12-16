Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439362;
	b=EWfIlYbiLdau2A00gKyHT8QBQreuReEKZyjgOQ3ltAKdNurxTPzQhcqvGOnaIq218d2K
	 GyZW36kp24QdJ8mUnXUxTziG1R3AqkeNw6k+a7bhBs4Edya19xR+uuX/rvo5uoxkvBqRk
	 NtjWdFcs07u7HIyafxo7+Plig9zTN0fpC7JGvn6SUI9qr+/KZs/JOcUVZFdu/+2hbSL2I
	 ngG8jEscSzYYsgBjsI5K7cl6uoy8OxIis1mDLOUF1CUgHi+DwHkiLpax//MiIh4/PSmlG
	 3KGMSVEbyHjR5ySOELV5bsAhGaepfLfqwg9IMQq3D01HxOX426GfGLxYeAdJtA5ehjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cOwqgDeUQhrm4GCNylrlxVSR5xL9FeHU9v23Rq3dlmI=;
	b=MxLpa3X82KcXo3J0KnDhVglYXhqlQnO4FKZVEg/ibI/SLn5EdVdd+UGMd7Hy/CFDq5ay
	 ckvuo4jeg3ezSkXzyvhAgfb7r0nlD2dEUIE2mMFBZJEenim724FPOhV+1/Xdg6b0WYvOI
	 V8fznDRlnRC4P94dEmrXsyTlRwVnBUDk/aJcXcQFviDIrIN5YdolmytFvIuE1n0vo9c1e
	 xNcHEZFg+exsNju6GvImGtUCicr9SO5h6qAP89AvKdNCXeW4ycmKNARPH/fTrloJp3Dug
	 r6qEmPXbCzJ4uYxsThsmC9Lb29DRl7G8JAK2PJrzLrOjRYpZ8EmxV+qF/qLIE2DklLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fnhJ0Vi2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A91606A324;
	Wed, 16 Dec 2026 16:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fnhJ0Vi2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADBDF1F01565;
	Wed, 16 Dec 2026 16:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439362;
	bh=cOwqgDeUQhrm4GCNylrlxVSR5xL9FeHU9v23Rq3dlmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fnhJ0Vi2FTtia5uCfkT+HJgbQaZUu6a5pkgM6hnCL+xy3ZvMshrDEyzi97gntpI0v
	 WQ+trII8PP0qVnqaN8Eko35DG6QIF1mTYq4NlrXixS+s/5/9s5rIt2GDpQGa7F/cFT
	 3gE8zBGVFmzAhTJ2ZMbdA2UmChKUeh65AS2Pg5iA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 669/986] cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported
Date: Wed, 16 Dec 2026 15:48:48 +0100
Message-ID: <20261216145344.941636755@linuxfoundation.org>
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


