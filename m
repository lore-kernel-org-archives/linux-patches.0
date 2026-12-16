Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440560;
	b=N9zfO8MQ5u2cGkParbMPAOJOZjV9ZKpPk/EX5ycA72xge6xQf0QJtjnvdmxFB+f0at0b
	 NQ9rCWz/ealmWeOlDohjneq1tK5EojGCZpuLgCpYpjsiJPDe/LJn4vYXfzL8Kc1vVY2fP
	 4iyurvMpz5VUBxufOXBVu2Q1IHuQkXIM65oU9L7ZlVa0UFWymt3luGGOIzOhHK8KEOmS6
	 Q8kvdJgQPc8WhOC9r3leOpr5ulpw41M0DhducS1C8psEm2OqcRYBN9uuXqFXN0CUnEZil
	 WOmOnWBlKAQ6rukn8dBTvK1SiR5pABYKau/A/jbgtkAbd/G/5xy55Af0GJxImB0ehTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440560;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6KkYG578wuhcPiQjrkTzslW6S/EBrierzaz4GoumEro=;
	b=Ku8Lu6k3ejq72ImpSzJ9lVq6+qjklnCE/5cCzfA6qNWsXDQA2op5ampfNTqkvh1k7SjX
	 uYo9VvgSktOk9dyramSxt3KSJhPXAGxpyWXalvsb/cJSbJ0/SF6Zff30U3e9IgvJA0Gz5
	 F79imo9IKkiRmY1+UxEY/Md6bcIUcJHPd3eI2SbxrfDYfOkCIH49nrWRN97ESac7VXvF2
	 5PuAbh7U+N2eyTrlKftktaXCGzgmPQTCU3mb/5RJv3ymURRnIgNHyWgKF4uhQeoTpVIWy
	 eR9MAlwnYXibhOunJo3wYcfjt7o0kxPfk2utBxflwVWC2NXeCBCpYRjwEcoIgA3kr4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X1IKQffe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A29D606A320;
	Wed, 16 Dec 2026 17:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X1IKQffe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE22C1F00936;
	Wed, 16 Dec 2026 17:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440560;
	bh=6KkYG578wuhcPiQjrkTzslW6S/EBrierzaz4GoumEro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X1IKQffeqqEkeaSmNfibdP8RbiEviZcLL/GvjEnD3q81pylGmpAw56KLZlO8KfIRe
	 cH3C/BRSN/YUwSie2pd3gZa4DJYanePzq+1f33p9joONg9PGoYsnsqK99e2gsF2z24
	 WfHOSbyGT7/CYRB4b8W81B2nY4+BAC4+GFpuZl7o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 113/747] net/mlx5e: Copy back only replay_esn after an IPsec ESN update
Date: Wed, 16 Dec 2026 15:43:03 +0100
Message-ID: <20261216145308.716269967@linuxfoundation.org>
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

From: Jianbo Liu <jianbol@nvidia.com>

[ Upstream commit 3af1d1597021988c9c078938160cff335f6ac0f1 ]

The ESN paths rebuild a full set of attrs from the xfrm state, and
mlx5_accel_esp_modify_xfrm() copies all of them over sa_entry->attrs
although the hardware modify changes only the ESN fields. The rebuilt
attrs do not carry what changed at run time, so an ESN update undoes:

- attrs.drop, set when the lifetime worker expires the SA;
- lft.soft_packet_limit, reset by mlx5e_ipsec_handle_limits();
- the MACs and the drop state programmed by the neighbour event
  worker, which runs on the same unbound workqueue and can also race
  the copy.

The software state then differs from the installed rules.

Copy back only replay_esn.

Discovered by code inspection in review of the next patch. Not
reproduced. The ESN update was tested on ConnectX-7 (fw 28.48.1000)
with SAs starting just below sequence number 2^31 and 2^32: no loss
across either boundary.

Fixes: b2f7b01d36a9 ("net/mlx5e: Simulate missing IPsec TX limits hardware functionality")
Fixes: d05971a413d3 ("net/mlx5e: Add SW implementation to support IPsec 64 bit soft and hard limits")
Fixes: 4c24272b4e2b ("net/mlx5e: Listen to ARP events to update IPsec L2 headers in tunnel mode")
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261126215614.792598-8-tariqt@nvidia.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c
index 8f22559e373cd..22a7d91131e16 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_offload.c
@@ -300,7 +300,7 @@ void mlx5_accel_esp_modify_xfrm(struct mlx5e_ipsec_sa_entry *sa_entry,
 	if (err)
 		return;
 
-	memcpy(&sa_entry->attrs, attrs, sizeof(sa_entry->attrs));
+	sa_entry->attrs.replay_esn = attrs->replay_esn;
 }
 
 static void mlx5e_ipsec_aso_update(struct mlx5e_ipsec_sa_entry *sa_entry,
-- 
2.53.0



