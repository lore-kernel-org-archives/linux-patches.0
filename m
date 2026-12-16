Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443770;
	b=sFBvWXCR6tnsw50m/vCdkK6EEA9pkXuAevU/FT+HwU2T9CkQXT2UAR2Q3K90+xVVb+lp
	 lQE+rFxKQv9zS/2Wy34dkoeqzSJxii5rwWhHHHwtC7EfXH4VyqBDy8Nm0yMMdYwXk5P89
	 AD61+ZK8TWVn6rOtVRp2yCgPfOnYvh3G0t+RKx1+7CID28cpTZuvB8QmxtC/hcqRvROMb
	 p292h2bK1ED2VxywvKMuqTBEttipzg0A4pSnRx2Q1NLuPEmUMZDEFu21qWlYDiEXyUwgg
	 mn7hshtkeu5naZryMLLDP3aB5uZqIzUQiVrBLvL+IbMd256Dc3jFtoPuOJ7jKqWS5oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wv9RO2Fha++scEjPD2Itz+5/qhjeE1WwITVxw8VWbCQ=;
	b=vPy2xiF545sa2azugqJfGeb616A/extx0DuwOxVfh11eammGyEL9q89SYrdh7BwAtVVG
	 3dvEOWf9/nSmqXhpyB/LEi5vc/dssswXLIfqhKSIS83SOZA7AzhWCkodyXH7H5p1F9lVW
	 sD2H3OqtVl7HjUeNzu/nQEibI8Vifw3KLTAWR4CGA7UYevyLn2vl8+Fts9dCha7Qiry4Y
	 5Ms+3U1As72OBk79nQEq97M2/5pyxz1Jqo6hABGFKdvhJNcyf+tGjQduRQSYoAjAUCUn1
	 VpZkIxFpeFfW+G3sJ5RIUPf/tZXpKDRCgg6H//fbT/0tp6sDXGmhb091HUGov7m/EwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=egpPLiAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 619FA606A331;
	Wed, 16 Dec 2026 17:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=egpPLiAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7BEB1F00936;
	Wed, 16 Dec 2026 17:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443770;
	bh=wv9RO2Fha++scEjPD2Itz+5/qhjeE1WwITVxw8VWbCQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=egpPLiAwe2l/isTVDZsEsJSpKOa2aWnvBppq/zb5evpg4OietdxLlRBl7OsxrPtpN
	 ZrQMxvVu2cPcS0eBvfY6IVaY+gE7grkbtYQ0kTy8l0E/75EzKKcwQpAYh1SzanigDl
	 hUXrU/5xKM2Hvh25//uFnZRnH+ENOOeXZwN7/NCg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 504/631] cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported
Date: Wed, 16 Dec 2026 15:51:20 +0100
Message-ID: <20261216145307.592929672@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -170,10 +170,12 @@ static int psci_cpuidle_domain_probe(str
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


