Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432914;
	b=anx5xuKV1fMA2paUf1IdMtIlDoFoepwS9Row4N69oEgQPdAlpeiApWzt5JeoKQcR1Cjf
	 Opocy52g7Lk0YRp9J+XDiFkwr5GNzJtVWBUQi6/arcfcy3UXw+hyuFHui9wplWORrXCt3
	 FFM3cY+AvUc3JK9mT09o5709yCtlueYlZVDB8UT6irdgT036NV5njAZSzT/xQZZoB/1SI
	 Q1DSz8jmiZTpBmatTI02QxODAH8xePjfaEeTp5fo3uKEsI0DbjLglD7cLX2h8qfTiRFE9
	 Bhu8kas/DLDF94f8b826TZvPm2FpdFGyxh//a31A1fpJFixf63pKyM6GXJRZTa0fovQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432914;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AMW+QpL3QdSiXudEj0hHXR5YA0w1q1lBGztTW+bGwkw=;
	b=tiOdq5pvYBxnzi0KitUT4LPoJOzzQRdlJBc3KhZBy/TnEWNnn+tbwCS60EJiBXu36ylF
	 cf0N/KxsmZ+EMJLP5WwkldTLZ5KeUoTI1s7rTqETfgG1GmTy1CC199W3ZPz3rxD7s4vvC
	 Bld5Ztx+b5wFHmNd7z3M6/cyOO/WtzhepNKBfu4cMo0vEmW4VRmJf7b+yI3jO394CzZKT
	 H7W5wwijtGMIX2W6N+Ig/JAaBGt2RKdOzfDmJmZRe4ER6fFqRQCwYFubHBhn36iu0D1iD
	 hvj/qWm/gD3ZMaQPE21SaDqoNcxaAyN7xR3GFPrOjZNulfT48B1/qb1NpgL2EmnEqzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ywN/nEsa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF9B606A31D;
	Wed, 16 Dec 2026 14:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ywN/nEsa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70A361F00936;
	Wed, 16 Dec 2026 14:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432914;
	bh=AMW+QpL3QdSiXudEj0hHXR5YA0w1q1lBGztTW+bGwkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ywN/nEsaiSAeckqRkrm5ZbZsG1gBu/GEOpdRg9QWBkKTXY7N1N6Xc0YJ8Fe+EYbuH
	 ToNpbjS+QrO2LGf09pfsWGSLZvCUGaPpFAiO6Y10gWmrtnCUvCxSeMt2snwCogX84t
	 5sM31PKqx6oJWdp7h0jhVdv3nWJHSYcH+QQPpY9I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianping Li <jianping.li@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0019/1124] arm64: dts: qcom: glymur: Make the ADSP remote heap no-map
Date: Wed, 16 Dec 2026 15:36:00 +0100
Message-ID: <20261216145343.189979443@linuxfoundation.org>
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

From: Jianping Li <jianping.li@oss.qualcomm.com>

[ Upstream commit bcd702e52ae0a480b3f24f8838aedb1ee1ec25cb ]

The ADSP remote heap is declared as a reusable shared DMA pool.
Allowing the kernel to reuse this region is incompatible with handing
the entire region over to the DSP, as HLOS allocations may then access
memory for which HLOS no longer has access permissions.

The same configuration has caused synchronous external aborts on
other platforms when the kernel accesses pages within the ADSP remote
heap.

Replace reusable with no-map to keep the region reserved for the DSP
and exclude it from the kernel's standard memory mapping.

Fixes: 67641246eabd0 ("arm64: dts: qcom: glymur: Add memory-region for audio PD")
Link: https://lore.kernel.org/all/20260701-glymur-audio-v1-1-2c3862d95a09@oss.qualcomm.com/
Signed-off-by: Jianping Li <jianping.li@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Link: https://patch.msgid.link/20261015071511.977-3-jianping.li@oss.qualcomm.com
Signed-off-by: Bjorn Andersson <andersson@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index c947dc737a53b..128739cf696fe 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -691,7 +691,7 @@ smem_mem: smem@ffe00000 {
 		adsp_rpc_remote_heap_mem: adsp-rpc-remote-heap {
 			compatible = "shared-dma-pool";
 			alloc-ranges = <0x0 0x80000000 0x0 0x80000000>;
-			reusable;
+			no-map;
 			alignment = <0x0 0x400000>;
 			size = <0x0 0x800000>;
 		};
-- 
2.53.0



