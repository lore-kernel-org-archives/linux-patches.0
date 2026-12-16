Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445400;
	b=SbNRrnNti126+2NmgYZey5l4z7JtbrlzGNNTspkQTfLRsALP2YWZjhLo3tOA60DvBA1h
	 s4IJK0+282kvyOjPzUFULrqID4Qts/jNTA6gQo2vnzKBeJAL2/nCsUqeVt4IHCzhk1TX0
	 DAkhwZBcPcL8tWV8dfQeruIcibGpdM19GOfAL1MUguv/2JFG2tdjqJni6nQ+ToIA6eUyx
	 L3U0qp1ieuaROzbthOtO1Zzot5s/2LPwDpcxIOLNQymY+a0iJfNP21gSgIcHOg0W48OVT
	 EvXRe1n0ymQoBlQWaGa2TdwcK8xxjHZHjAvDmm1+zoOUpcFxx1vybpAK8RU6j7DSd5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445400;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YmELkSR68mFmG6SRW/lLQuneXFSnCmvLEjLWYt92u1c=;
	b=Ta4+jbDbnWgskcder1Do/bfCg5pKnpfXCdVUtOXFy0rq3JZRP2ZGc0H2+81CqYV3vlzI
	 eo5H3dlXEdHwFa2ITzH93hRMmCKcXUF7m8guThfVueeyLi85hwgT8ChtbgRBp7AsoQqLV
	 9otvBE9MwHa+W7yfM7CdTM5wN8/potv0UV4DkVaGDGOP4QyHQwI740K4BoIBCTlmcd8gU
	 GjFcCqjt1/wop18m65WLNc6LpKCIrAoUhLQbV1MJCSgKI+amn0OSAzGUSmAFmbUqw1O69
	 cBTiDGmUFBmdhXTQIJKh4Oh5yK5QJJKiXNYFHA5leS+XgL7rf0KlSqQEHH5lQfMAL/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o2JB3dVO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B89606A31D;
	Wed, 16 Dec 2026 18:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o2JB3dVO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D161F00936;
	Wed, 16 Dec 2026 18:23:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445400;
	bh=YmELkSR68mFmG6SRW/lLQuneXFSnCmvLEjLWYt92u1c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o2JB3dVONmxAE4X7SBy+TDReH3yLzBZmFNy7Kcbg7Lw6GACY3ErHtdRra0x8bZ7we
	 k6Zu2PVMsdBIwp3x44QyS/hbXI4MCDLpPNo/ZxnvFmP+1tt3eMu+u/0QiHRfcrFmux
	 KKCZ8AbsuaS7cEz1a1hkh7FQeQr+pbEvvQXhcnS8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Delaunay <patrick.delaunay@foss.st.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 445/540] cpuidle: psci: Skip SET_SUSPEND_MODE when OSI is unsupported
Date: Wed, 16 Dec 2026 15:51:42 +0100
Message-ID: <20261216145258.578163126@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -167,10 +167,12 @@ static int psci_cpuidle_domain_probe(str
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


