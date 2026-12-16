Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436287;
	b=1+m0xLmyDaGrH6zY1iwuRVioRS2OkA1To6Q4QhGql4WqLXX61fL3AgaGfuUtuhckDmB/
	 mE3W/Oi9O8iRrUmBhG8W+LNaw6EZqscFkBaQ/GWFvdMySxEwOq3Fs6dhN7ts4kqNVDW/S
	 /WuppY+t4GY35eGx5Kb02/in6RJ9KE2Qmd2vGa7DmSSX28/m0Ol4cDAb4Imi8Wx5cLjoa
	 MrGOR3OP4D83Exww5M09fJmGuobwh5J/fhASfz6z1YH1JwHOobFPrtQ7UHdWeuuGTUOdx
	 yIg9u1/8m05nRM2S2B/817xMHqjHfInZOWWmnfAI0KVxss1UDmnMPJGLckw46tm1axg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RCwH0S3/EiEUuLKVS4AjzUs2aCQRaiWi4aKgL5IdKi8=;
	b=yWhUOje48EW3WW9UJbPZMgTjfNVePOwCtJ0Esf9EZGE7Ho46Yc59QJ/zQydcagwK8g7h
	 /o/g8RYFiHaBAuzLROJozky88A4MI6H2vDRk6oji4utylkzb227kl/gADWY9tLqf6bAAF
	 209ArGcp6dZWFsgeDYaG6qai+SUFCKPPXI5fJehBfS+WOpoPPQdKexyO86O4zWNy/cB26
	 RI2BsTmC1/zh2bTLug/3WW4Ebqzy0UFnF8UEcnq+L4j/QMajozLe33BTkaX154IjR73ak
	 IrX3kWuhajWh/PzYcASdi2gwIp4i9cjxgDVkDNNy8KGKsSKboOgfbkBJV8pBtaLVt6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NWVm1sRh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BC6606A322;
	Wed, 16 Dec 2026 15:51:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NWVm1sRh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B80B1F01562;
	Wed, 16 Dec 2026 15:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436287;
	bh=RCwH0S3/EiEUuLKVS4AjzUs2aCQRaiWi4aKgL5IdKi8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NWVm1sRh1M2AFRdJO2qAyNnyW+Ma166Ky1tDgENL4rKmMSjjpX9ROsu9BR00FqWqE
	 PoaOs+kUf+fUxG1/QytYP5UoSk0682wvNwg9pbegHMvzJNe2B5RNd12alO8avqX4S7
	 pb1xB9OpRqu09lPC5WK6FKrNEAmcmcvHem83+bz8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuwei Chen <2522445001@qq.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 1002/1124] pmdomain: samsung: fix device node leak in exynos_pd_probe()
Date: Wed, 16 Dec 2026 15:52:23 +0100
Message-ID: <20261216145407.879793064@linuxfoundation.org>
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
@@ -153,6 +153,7 @@ static int exynos_pd_probe(struct platfo
 		else
 			pr_info("%pOF has as child subdomain: %pOF.\n",
 				parent.np, child.np);
+		of_node_put(parent.np);
 	}
 
 	pm_runtime_enable(dev);


