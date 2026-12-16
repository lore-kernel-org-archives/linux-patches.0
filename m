Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444142;
	b=azp4iLfwHyLP2hRDFvFPNneOxNLHGzTeL6veFGcK0K48+wqmbusz8A+C9aY1jw+z89+m
	 hgtau84JAqf1jslHqMYSkDxT+Qscx0uiokEQlq6YG/MQRxYvyOjLmvI935j4JWv5fvEU+
	 m09JTrfRmZY7xSi2MazDmP5wPSHUV5RXIohdPypOUK1/oQ7pWhC+Q5qfY1xvXQ/gmmqIC
	 q9Fi3oh/Kz9iNmA53PrYWXXPRwxKXhfejVgr/RDQqLsYSj5jJGSxkyZxJRot9fKgHN7PN
	 xh+6XDYyNzAsHo9z74BVEgEqzB/D4ejqru/8AZjR4hOdLIL7FzzNKH1g1bsFzKCuLhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444142;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mVYa5RcIvhiZCHnmM7QX1NPsNpe9YvBteLoFT/ZDlt4=;
	b=N8dmKOHSrz2EPAMXkrTHlsmXoPkeTLdUbE5y02hdzzsILf/xEK3q2ViMzBO26bes3vgk
	 9WrwOdrmBmC1EouQkUKJfznT5kiW+bLNN87Alo0lDnrwjIq3LEIXvwVWC5AiLQ+P3mG7i
	 uvgWwLxFnPf3SPVL1JxyrUi2kBhyCq8O8FNk87SRqDJwhXKQyWjgCzRUXcKtGSMfvMsrA
	 Z8q7cxfMB8KoMef4JCUfvJ6cZCJg6sFRpSssb9ngSqxZJ9scNg1v1zVcFlGqQsv5EXl/X
	 1hA6bPhiiDooLrbAqxm9IHCm5pHp9+LUYdx1iBaSovM5I4CY8DKDJFOjaHL1/JpDYFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k15lazoy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAC9606A31D;
	Wed, 16 Dec 2026 18:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k15lazoy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08541F00936;
	Wed, 16 Dec 2026 18:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444142;
	bh=mVYa5RcIvhiZCHnmM7QX1NPsNpe9YvBteLoFT/ZDlt4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k15lazoyS1C2B3nU6rJJAo29eZIPSsVmiNOXuLYjfabDHIfyqI5mPrPKxIERG33t9
	 Hissc5GYfSDcH2VBeGNTHDzyzK/xXQCb7Jo6j+gVT7X6rdQXc8vMotDEEAfm30Othp
	 IGMH66W0YH6SXmMprGwvKdpOkTI2C7Mqy0nVXV2k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuwei Chen <2522445001@qq.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.6 615/631] pmdomain: samsung: fix device node leak in exynos_pd_probe()
Date: Wed, 16 Dec 2026 15:53:11 +0100
Message-ID: <20261216145310.622539596@linuxfoundation.org>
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


