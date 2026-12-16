Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433709;
	b=UuRxwSXRaNbf4cdxXqR1UlaL4LPmY2mqlyENlDr8y760Ub0TexojUuZ7poXpxClGI6Xs
	 COd8pvDuX6En2R8bTTeyLCFzKwUZcav3maLtFUBkgAsWi8q0lsIldZ7M6m3Pg6qa9arNv
	 lwO4jJYolG3Pn+M2Z0EVj0Tcmv1AacPLwhl4JyWVkuVv4AfMTY+sf+qJSyTHqshOasV+V
	 ecwQnYjBHAIA8HTfXuGQn2tRKrB336ICVc80v/xutPzdCtycfGX2eKNQTJZuZ8eohDvyU
	 UflLOBQ8GswUEiB7Zf0CbNNmqXvq2cVWWTEibWxNXxOs8XcUyBj4+vUvGpasZ7vnx3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433709;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H1L4n5bRNXZslDeLAcZY98DcjbEXKD+EDbUNR3fHNNI=;
	b=42NYx3F5dXJLvwHQuOZkO2SCOHMDrs5Xcbnz2c3SPWIaJ6EsZhCienNUh7zpZn7+mYk1
	 9OjK9R3W+sBMn63831bLgmY0t8X6L+0BEDQY0QFzgARHnE6hHJoOxdqqhbEeE4HOhASdc
	 qL0238zL9kqoq4Py/Duzpmb5ulEfGAgX4erCGGkZeNlGyssItjIxUbi8Tkh3A18MhFGSC
	 m3nDj9RuGwEf0hrx9SndEBilmukj4Y2jKD2H/C7ScxTpRJG+z7sdXoErcdNgcHIVBFU+e
	 LrTpBDavVybkcM1T09QF2ZQlOlyY5jSqxmATpjSaTKNiL0EoUFaDsaESeUjwQn6kShw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fduYjFfR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3348606A31D;
	Wed, 16 Dec 2026 15:08:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fduYjFfR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE7E51F00936;
	Wed, 16 Dec 2026 15:08:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433709;
	bh=H1L4n5bRNXZslDeLAcZY98DcjbEXKD+EDbUNR3fHNNI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fduYjFfRWRWSaEpdMKnLtk14Vmd9F0FDs/kNtXpOPFugvpdBnZgYj++iKdjg8eHwl
	 5qJ7ac/ndRBkca4SVUHWRWF1A7dc2w+TxszsDEtYWdJh7ApThoFBA1mkvmWsRFC8So
	 Sl0q+ooWW1Lgq8kDCAwLKMIUZh9ii7EwTVSacMlA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shay Drory <shayd@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Akiva Goldberger <agoldberger@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0302/1124] net/mlx5: IFC, enlarge active_port field to support 8 port LAG
Date: Wed, 16 Dec 2026 15:40:43 +0100
Message-ID: <20261216145350.016755095@linuxfoundation.org>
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

From: Shay Drory <shayd@nvidia.com>

[ Upstream commit a2239d5dbbda3a61b6323df8836f605921a29f7f ]

active_port is a bitmask with a bit per LAG port. The cited commit
enabled 8 port LAG, but active_port remained 4 bits wide.

Enlarge active_port to 8 bits, as defined in the PRM.

Fixes: e0e6adfe8c20 ("net/mlx5: Enable 8 ports LAG")
Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Reviewed-by: Akiva Goldberger <agoldberger@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261112182940.3655773-1-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/mlx5/mlx5_ifc.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/mlx5/mlx5_ifc.h b/include/linux/mlx5/mlx5_ifc.h
index 12b9a81e56214..6d0da1af3e2ef 100644
--- a/include/linux/mlx5/mlx5_ifc.h
+++ b/include/linux/mlx5/mlx5_ifc.h
@@ -12265,8 +12265,8 @@ struct mlx5_ifc_lagc_bits {
 	u8         reserved_at_18[0x5];
 	u8         lag_state[0x3];
 
-	u8         reserved_at_20[0xc];
-	u8         active_port[0x4];
+	u8         reserved_at_20[0x8];
+	u8         active_port[0x8];
 	u8         reserved_at_30[0x4];
 	u8         tx_remap_affinity_2[0x4];
 	u8         reserved_at_38[0x4];
-- 
2.53.0



