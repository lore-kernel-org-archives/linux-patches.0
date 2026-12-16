Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440476;
	b=Ozve3HHGAmP0u20iKHF6ddf7r62yS+bSoHC9Wg/ZxibWX7DoAtJEszR/OmShbIC/tn1F
	 xHMrMby56uhc0DvsYjJm4bfVU/W5IcjuBsFVokuemhXqTdEx1omQDwv8tTLlFZv3R2DX+
	 DjmxnLMQH6XGqpejW8pAtHktzS1Uza7RL3+ecOSvRJOBW7n/vBuo+9TmZpCo1UmMXR+AE
	 HYr/ZoGXA0gYb0ick0pJuf7Mtl59qTCYyRG9kTKeMuVXdwoYhglTxjAiswdI19Zu3K9Pf
	 6uhPGK5CNaG8wOYPob/W9cmd2DzQ/FcwG5Cd/a4wPgmth4vsY8tdhUhW6FocpoI5Y6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7Jl6/t2hHKhUMlVW5uCjRzGCXums1khblRYjgpKJ33c=;
	b=GMT+zpgrDNM78WOPmOSaqO4TZPO0rP/haUKD3OaxC/C56pcHjGcAk3B+Of7Nlnk5a/QW
	 4PtCSUxV/OhBlkSzRRcx/LbQKJm0qOJMJfzhx1X7DdAR2bkRiop0yJHQbSQP80caefT3K
	 ml0oJAqnKNY0qBoa8x4pad33kZyB0jnGsx/+SOxfpCgcxrj8Vyb6BPRM+qM7HZYak2sm1
	 k8e/zkILRcLU6gYrMLcpt4yACsIan+DF+Q5eMUc9hXRNT0eWffA7PFVeH4FTmYsoPQ9EG
	 NcmUknTgB8hxQvR1PUc1FMcG0kg8pRv1GjyOxYRxLaWSIhUKX//7lFnhLRZDb+rouwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DlMHhGET;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A07606A686;
	Wed, 16 Dec 2026 17:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DlMHhGET
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20AD51F0156A;
	Wed, 16 Dec 2026 17:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440476;
	bh=7Jl6/t2hHKhUMlVW5uCjRzGCXums1khblRYjgpKJ33c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DlMHhGET1Nb1tyDnr7XURQQ5f8jMYuqM609Swj7cbl4jAyznq2dgLhzL+YvIdgL3J
	 TLdcp6LMpySy3LGKOnLEH6wara+KikKk95xDEqjmFlwEpH9+Cguzi3TXyrIa2oYrSM
	 w+FtNNwWIPyFSp18QhwiJdqLkkaWjbWXS4x+ZcWQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jason Gunthorpe <jgg@nvidia.com>,
	Alex Williamson <alex.williamson@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Alex Williamson <alex@shazbot.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 082/747] vfio: Reject a second cdev open before mutating shared device state
Date: Wed, 16 Dec 2026 15:42:32 +0100
Message-ID: <20261216145307.883186031@linuxfoundation.org>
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

From: Alex Williamson <alex.williamson@nvidia.com>

commit 258ba46543abdd36844f04bba8b4022a5731d873 upstream.

The cdev single-open check lives in vfio_df_open(), which runs at the
end of the bind ioctl, after vfio_df_ioctl_bind_iommufd() has already
updated state shared across all opens: vfio_df_check_token() can set
the PF vf_token and vfio_df_get_kvm_safe() records the caller's KVM
pointer in device->kvm and takes a reference.

A second cdev bind of an already-open device runs both, only to be
rejected in vfio_df_open().  The error path clears device->kvm and
drops the reference, tearing down the current opener's KVM association
and potentially resulting in an unbalanced reference on close or
premature release, while the vf_token remains clobbered.

Move the single-open check into vfio_df_ioctl_bind_iommufd() ahead of
both mutations, so a bind that cannot complete leaves the current
opener's state untouched.  df->group is NULL on this path, so a
non-zero open_count is exactly what vfio_df_open() rejected.  The test
in vfio_df_open() becomes redundant and is removed.

Return -EBUSY rather than -EINVAL here.  The arguments are not invalid,
the device is in use, which could be a transient condition due to a
delayed fput if the prior user is terminated.  This provides
compatibility with the group path, where a group open returns -EBUSY,
and users may choose bounded polling to detect such a transient
condition.

Fixes: 839e692fa4eb ("vfio: Make vfio_df_open() single open for device cdev path")
Fixes: 5fcc26969a16 ("vfio: Add VFIO_DEVICE_BIND_IOMMUFD")
Fixes: 86624ba3b522 ("vfio/pci: Do vf_token checks for VFIO_DEVICE_BIND_IOMMUFD")
Assisted-by: LLM
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Alex Williamson <alex.williamson@nvidia.com>
Reviewed-by: Kevin Tian <kevin.tian@intel.com>
Link: https://lore.kernel.org/r/20260911170429.1642480-2-alex.williamson@nvidia.com
Signed-off-by: Alex Williamson <alex@shazbot.org>
[ adapted to 6.12.y: place the guard before iommufd lookup ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vfio/device_cdev.c | 5 +++++
 drivers/vfio/vfio_main.c   | 7 -------
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/vfio/device_cdev.c b/drivers/vfio/device_cdev.c
index bb1817bd4ff31..e6bd6fa332801 100644
--- a/drivers/vfio/device_cdev.c
+++ b/drivers/vfio/device_cdev.c
@@ -93,6 +93,11 @@ long vfio_df_ioctl_bind_iommufd(struct vfio_device_file *df,
 		goto out_unlock;
 	}
 
+	if (device->open_count) {
+		ret = -EBUSY;
+		goto out_unlock;
+	}
+
 	df->iommufd = iommufd_ctx_from_fd(bind.iommufd);
 	if (IS_ERR(df->iommufd)) {
 		ret = PTR_ERR(df->iommufd);
diff --git a/drivers/vfio/vfio_main.c b/drivers/vfio/vfio_main.c
index 5dd0d6cea86c1..686e3ba14cfc7 100644
--- a/drivers/vfio/vfio_main.c
+++ b/drivers/vfio/vfio_main.c
@@ -566,13 +566,6 @@ int vfio_df_open(struct vfio_device_file *df)
 
 	lockdep_assert_held(&device->dev_set->lock);
 
-	/*
-	 * Only the group path allows the device to be opened multiple
-	 * times.  The device cdev path doesn't have a secure way for it.
-	 */
-	if (device->open_count != 0 && !df->group)
-		return -EINVAL;
-
 	device->open_count++;
 	if (device->open_count == 1) {
 		ret = vfio_df_device_first_open(df);
-- 
2.53.0



