Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386945;
	b=ACGxG8LlcDkgvEB0dKDN1IBfdUKuOyjR3+qnVhZJC/ywT4S57S2AIkO+6jM5qybQOWxp
	 7zDEa3gznVvd1eekgpG0lTVceLoDuDLbSgQIrFMp22/cqvmzEp6EG0MLQaKr1OIY9/Q1V
	 4u1q1BFBBzHw0mLO1wLIe600fSMevxD++VhIJNO5O4lr+0WEoti3146mdRUL8daHzEhk2
	 pMWrVDCQQyRbu6xbYh5RCFqwIAyw6npQ8XT3Xv9VbkKi4AYU3rIKzGcq90afdeBrseCwI
	 sO9At1VOVFLY9nTvRASe8cgjpFkdiT3z3tl7cf+2OtAwUZ18JNA13evFLcy6/k6GgFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j4845DN+a36iGmKPlFXXBdt25zWh3NxCU5hXQyztRZE=;
	b=DG8tofUQoSE+7k4EIhoCJPVc14xWm5sa3/tQEgpCJnRBgcfE4z1y09xx56pCcRLlLW7y
	 teMXF3Y8qJCR05Sr70f/kPsmSAM3/iE3OmcVh+nbe82zEXM+eJuXlbXmreL0lPLTQ5HWQ
	 B96z+BXO4Jd6Fb2o2+fz2JTbpRWJk5TAK5wI6L1rLUR2tJbE4q1bkrGTI5zVaFVd2rv1W
	 O3jUIjYjJXZsMeA6meUdMdVArLtRMZlyZhf5ecV3uVZWcXMf/mj3FLp1UkMDwPSy/ldRW
	 uMk6wOA8T1rst7VIBQx3HT3iF23rCiLCBiD+6DYP1vLnlsOVoVA9ACFjJyuXIh0UqWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tBk0PdyM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2220606A322;
	Fri,  4 Dec 2026 12:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tBk0PdyM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10BA1F0092C;
	Fri,  4 Dec 2026 12:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386945;
	bh=j4845DN+a36iGmKPlFXXBdt25zWh3NxCU5hXQyztRZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tBk0PdyMZSOUCHLEeBDbzoRF+YxKxqKDeYLmRdgEm+x+l1ueGytYkTDuKPLaN2ZDm
	 9HB0l46rcRtdk87crA3YyVFvpNmK4OOe4Xpl7keoCRrXpAyanZQsGpkjhhuSfFiskd
	 HAh+Qbh3HEaFQjn2i8qqtffGyHu9IEH7wUTdIGjU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0070/1059] vhost: reject invalid IOTLB update permissions
Date: Fri,  4 Dec 2026 18:53:21 +0900
Message-ID: <20261204100645.907232855@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Linfeng Sun <linfeng.sun.dev@gmail.com>

[ Upstream commit b179f21d2d8a60ede29a00472bffdefb0284ef39 ]

vhost_chr_write_iter() validates the type and size of an IOTLB update, but
does not validate its permission field. An invalid permission can therefore
reach perm_to_iommu_flags() and trigger its warning in vhost_vdpa_map().

Reject IOTLB UPDATE messages whose permission field is empty or contains
bits outside VHOST_ACCESS_RW before dispatching them to a backend.

Fixes: 4c8cf31885f6 ("vhost: introduce vDPA-based backend")
Signed-off-by: Linfeng Sun <linfeng.sun.dev@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20260913-fix-vhost_chr_write_iter-v1-1-76bf1f436cfe@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/vhost.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index d68f61cef67e2..3e0ed85898b90 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -1208,7 +1208,8 @@ ssize_t vhost_chr_write_iter(struct vhost_dev *dev,
 		goto done;
 	}
 
-	if (msg.type == VHOST_IOTLB_UPDATE && msg.size == 0) {
+	if (msg.type == VHOST_IOTLB_UPDATE &&
+	    (!msg.size || !msg.perm || (msg.perm & ~VHOST_ACCESS_RW))) {
 		ret = -EINVAL;
 		goto done;
 	}
-- 
2.53.0



