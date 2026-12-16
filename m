Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442284;
	b=jpoBnfBsjCIecTYz7+9QkBz80bicPsi9g3Tz+m7EPJitg/bMbAR5I2GnvVWZTGv3dikm
	 uVami+OgYsuPNNTifVlq6gs8yLWs5WtzXabWcjy9u3LHyE80zMP31kwIhR3JUVLcjit0E
	 8SOAER2H9uBuQffPUgFolnJ6E5PLPhzoRsG1KhX3+oFhAR7F4anh5fNaZ/jxn7j8Tthaf
	 vjH4ItPxVziJri/6/YyWbwwPZb+FtJc3UpgOEDOXOiKdDZoAa4fQ7CrwFUK6p67v/OQ02
	 zeN/rAm/qxv2sig9Pt4aVFxFX+XXuj1Qd1fDCsybPyYFISIofP/ssvEtjSrfLSfBoSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eSNjXM07K4XSrYxAFAgqKUnSLYU5YuRVLA8GrgxGaYg=;
	b=2T4Rk1Nqh8Flk1fkcDTkwwinjN21zbt1YrhZ0R3wBbVC7W/iLmPuPaMYCYsNfaKDIcCr
	 w/qQJV8WTuZLu/DeWwAtSCcDrMM+NAXwJBkv6gX0OnqSwJf1eC4HEScxYY0On/8mJmgtK
	 x9+m/1nRLrmeHiVUC3fwvmHCzh4CkMbE3KSCHouXnFzl5jzgXHmYOr3ZMilfX2pN/V0Mq
	 kSpgLiLTWoAMX1h8RVBi/pOn8GtKxtqgIv1gNH9HHanbHCfhzdzuU7j0mMtdOIqE5OtpN
	 ddjdH3wfyuUlzBd7Er9b6+v3ToVcBlh/3owqpWepJK1lwSNzJeLKb1jXeLjnx5yNHwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wv6ZBkfG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92C0606A324;
	Wed, 16 Dec 2026 17:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wv6ZBkfG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2856B1F00936;
	Wed, 16 Dec 2026 17:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442284;
	bh=eSNjXM07K4XSrYxAFAgqKUnSLYU5YuRVLA8GrgxGaYg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wv6ZBkfGTDkDG1JmZONOZED1dMZx0StahBuLa2SrlCojEO9WuOnn9BmmyD50bX0UY
	 Xrs70xlS4gd292WnZb6Pr63ggbvpQJfK7XXGoJwb3kudY3it9uM3vHERqazDbsXsa/
	 PIcQ11nPK6ONqyCTNTDpfD3FpL0dgDqMxa2GbddQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuwei Chen <2522445001@qq.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 727/747] pmdomain: samsung: fix device node leak in exynos_pd_probe()
Date: Wed, 16 Dec 2026 15:53:17 +0100
Message-ID: <20261216145324.785776236@linuxfoundation.org>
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

From: Yuwei Chen <2522445001@qq.com>

commit 249b101e717607a60904d46101916133997e3ceb upstream.

exynos_pd_probe() looks up the parent power domain by calling
of_parse_phandle_with_args() but never drops the reference to the OF node.
Let's fix it.

Fixes: c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular platform driver")
Cc: stable@vger.kernel.org # v6.6+
Signed-off-by: Yuwei Chen <2522445001@qq.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/pmdomain/samsung/exynos-pm-domains.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -144,6 +144,7 @@ static int exynos_pd_probe(struct platfo
 		else
 			pr_info("%pOF has as child subdomain: %pOF.\n",
 				parent.np, child.np);
+		of_node_put(parent.np);
 	}
 
 	pm_runtime_enable(dev);


