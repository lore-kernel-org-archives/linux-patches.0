Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912008;
	b=kutvJH8X7DUJ94KIRd0Y4fFLZ/4SvrlXF4Ly4DdTMOJyESR2PFjZ3Pdpur02cSlgQ+LI
	 6sVQ20/ACo4ETEyZ2mqMnvaXDmqBNg/2segBWswW5eCIkkyidMCL5VrLm1ItsQ+naTIwE
	 7zGaOQkKGFhdam4qx+xULwpXqcJzdDwm/d/pt1rfvMT1oKC5zuvf1W/4hHWhRywk5MEyz
	 plWU6xF+A4k1jn3cofEyeHdReCkIh+dDx0SFgYnLMlsQBNeWCC3RoIIiKS2/yteOn4+gH
	 nSHFiQUajiNTCLpQJ+jExanVJ/g3gRt4WRv5QK/cq6bwGq9YFcQea+vEYwmbrh90BHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vcQ/9XEgYqarQ/GZ+7tPJulkTtKTNGNMHPWzaMJczq8=;
	b=z/+WoKxzQulZkHXOyr96GN7QFWBvwGFeBGH+yI/jFcd2MafaAY9FPVZUvUgiuAXwTrLp
	 gsYJ29AEzkc8Cm3cZNMShq57ztXeC3gbJW43D36bxRN6hOC83CZEkHFyIZYgTAvCi1tDa
	 y83iVvBJ0J53kaLamD1L1cR8wvvDGFq5krTzuLxI2yoY7upHhmIfeJ9aTwYCjEPPi5F8S
	 sH2LaFqYbEhgYISzP6N01R2/xcvsXWvkRPkKygoU/Z61d2r2zWj9iUG2c4a1KkyytczIa
	 LIli5CObeMQ6m48laC8dIkmw/3fHeo3a50OvRdkJmhwM2TRf8nSadkIPW07r3mb/1PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=031p7KhA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE35A606A327;
	Thu, 10 Dec 2026 14:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=031p7KhA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270651F0092B;
	Thu, 10 Dec 2026 14:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912008;
	bh=vcQ/9XEgYqarQ/GZ+7tPJulkTtKTNGNMHPWzaMJczq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=031p7KhAdkXNrfAM8ia2xURcAd8s8DV04SLLblO2Y99gHrMTTh/bZAW1HssIiNHIR
	 aygAWs14LfF1hrNWtwWlIF7eXHLSaH1qFnNa8cya2Hu0mol6GkXKKyo7kZaAfp2N1p
	 UjZBgJuZDFTgT6uU13u9zACvsv0XMvrufRPcbMIo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	John Garry <john.g.garry@oracle.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 162/588] nvme-multipath: put module reference when delayed removal work is canceled
Date: Thu, 10 Dec 2026 14:33:54 +0100
Message-ID: <20261210134036.266450230@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: John Garry <john.g.garry@oracle.com>

[ Upstream commit 3f150f0f010f234f34a67897344f18e68fe803f7 ]

The delayed disk removal work is canceled when a NS (re)appears. However,
we do not put the module reference grabbed in nvme_mpath_remove_disk(), so
fix that.

Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
Signed-off-by: John Garry <john.g.garry@oracle.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Stable-dep-of: de11351db156 ("nvme-multipath: apply delayed_removal_secs changes to a pending removal")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 16d415ccfed18..53ec30d18d828 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4093,7 +4093,8 @@ static int nvme_init_ns_head(struct nvme_ns *ns, struct nvme_ns_info *info)
 	mutex_unlock(&ctrl->subsys->lock);
 
 #ifdef CONFIG_NVME_MULTIPATH
-	cancel_delayed_work(&head->remove_work);
+	if (cancel_delayed_work(&head->remove_work))
+		module_put(THIS_MODULE);
 #endif
 	return 0;
 
-- 
2.53.0



