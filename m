Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910978;
	b=ri9qHGHND75NMLvRi3U0XgBUokXbZs4QJn5+T2/CZN+s4eaAPTfTGzBq2BbgoaxxH24K
	 7/Qu6volMm663HQz1UjWOAZFhfxL+3KDky8wPyUoa6r6WxUgtukAc8nTE4DgfOUnYru5y
	 qkN8CoT+ZOQJJ+MAkSQgoiZDzsq0In+h32mG46LK/xG1LGQ+BTCG5cIIqccGlSE080/X4
	 sqGI45VDnwaiJOpqFVR/SVOIsg0NrbPfS4G/I+o2xZq9WDjlH8ncdZdB6Y8zWZ+f0IOGD
	 MkmvM0HJErM3YfaaZ4G77dx0pX7ivFNi6XFX/WH5fGoHm0JLXPUnmwYvqkaOUN17Fqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5MjF5cXTP+i/4K6DbQGzwWL6KYrhTn+4hdjD4E7+zzU=;
	b=sb6qxOZSfr6i3Xgi/N3UfhfKftD85reYV41qyVPGhbs6bGCVPxCbgh5/0eKkxaKztavU
	 HBSOb5s3W8NUIQ8z1o0Uy+DRHZzDgJj9t6lh8xjXcSxmKAGVV3DYz/YMDL5gqVPnY0avV
	 gpXBfbnxeBXH2us/3DywAlnNx6r67aIu1OMz9+GmaE/p3zr6YHC6LHeyPaOMVszwzE2Te
	 2OttTr/ZydorwyosI3Ti9/n7UDPja2CWkL4m07jwHimo8NjsF06UU7aaw0M9p9lSanhAo
	 zz5Gm6UkbeL7fLgtSm/h16Ycnf/MibeEhxBRPeeUeyacYnU8zrp69kCGVWbugZeShiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tkw85TB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317D1606A329;
	Thu, 10 Dec 2026 13:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tkw85TB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B661F00A06;
	Thu, 10 Dec 2026 13:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910977;
	bh=5MjF5cXTP+i/4K6DbQGzwWL6KYrhTn+4hdjD4E7+zzU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tkw85TB2OD/vqiHVFQI1itB7rvrfxjaavxh42MjY4NdWbHSltIHqTRp2Pyt57mUYm
	 7jq1ZVBpKlxPUX0CtcsICjebLIQjJ+6Gh7tQLlEYTPKqDYaDUm1sSI0vIeUboikjfq
	 gq+Hf5yJ7dNDSyXtBGB8Cq1XXMFf/onKqOxbzwfM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivan Vecera <ivecera@redhat.com>,
	Petr Oros <poros@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 304/509] dpll: send the device delete notification on the last unregistration
Date: Thu, 10 Dec 2026 14:37:31 +0100
Message-ID: <20261210134031.410700675@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Ivan Vecera <ivecera@redhat.com>

[ Upstream commit adaec0098d5d81c36e8d85c0b7ccc9298e70741c ]

A DPLL device can be registered more than once. mlx5 does this when
several functions of one NIC share a device. dpll_device_register()
sends the create notification only on the first registration, but
dpll_device_unregister() sends the delete notification on every
unregistration. Removing one function then tells userspace that the
device is gone while it is still registered and still listed by
device-get.

Send the delete notification only when the last registration goes
away. Send it before that registration is removed, so the message can
still be filled.

Fixes: 9d71b54b65b1 ("dpll: netlink: Add DPLL framework base functions")
Signed-off-by: Ivan Vecera <ivecera@redhat.com>
Reviewed-by: Petr Oros <poros@redhat.com>
Link: https://patch.msgid.link/20261125170234.294969-1-ivecera@redhat.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/dpll/dpll_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/dpll/dpll_core.c b/drivers/dpll/dpll_core.c
index 277692d12d3d1..c32e59f3e25af 100644
--- a/drivers/dpll/dpll_core.c
+++ b/drivers/dpll/dpll_core.c
@@ -534,12 +534,14 @@ void dpll_device_unregister(struct dpll_device *dpll,
 
 	mutex_lock(&dpll_lock);
 	ASSERT_DPLL_REGISTERED(dpll);
-	dpll_device_delete_ntf(dpll);
 	reg = dpll_device_registration_find(dpll, ops, priv);
 	if (WARN_ON(!reg)) {
 		mutex_unlock(&dpll_lock);
 		return;
 	}
+	/* The device goes away with its last registration */
+	if (list_is_singular(&dpll->registration_list))
+		dpll_device_delete_ntf(dpll);
 	list_del(&reg->list);
 	__dpll_device_put(dpll, &reg->tracker);
 	kfree(reg);
-- 
2.53.0



