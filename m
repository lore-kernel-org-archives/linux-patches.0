Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438790;
	b=kEjX37kHLZWoE43SnfJSfXn3An3yH4eTgG8xhQ2loUUxWIweuYX2DePc0y+V9gRnxtpL
	 wDGs1ZR36yYBFZNS7B8bvPUEP7Cz7IU/0TxK+Mo4IqbOCW1YhnwaoRqJ/8yfPzqhOWpDh
	 1TeVVJqrJ0F9KSKsEsYCy5x07oGb6Uf/AwaLA8r4KLElDejvn9DZmJABvYzp1xqTMkQO9
	 zg7p9BLWjGAhluO3YH8jlL2yrwC6EK9ifuBCkAHHWMK5JQb0KCGc1dVQDHR51f2poXVxq
	 v1aiBkvWOXTtszHzi6NsEjNBLuQb0iT9wqamATcJHVj4cKw4q29K49YJfV/CTrEYTdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=axPaWjypbD1UFIwww4K1Cte63wz7utrdihFUYaQA4Tk=;
	b=5hXHczazWDd1CbNiW9MlSgXM5HyPbokXGrpdl9i8x2pauq3bu5wKDFhKLIdNibphOtBK
	 qM53SXsRftUbRQ8wyuPPp7UY+RZeYosi6UOJUH80jJCBjAsLXm5hfDqSz9fGLQZPU/jeR
	 NOnGrMjWAdNApVi6JsDaY59JlkrbGpA9T0MO0+fPRg2i/InnvzjiBJ5MLj6XUrU6PM/wz
	 MT5iGJQAiTkvIQZxlUN3Kt5iSmfBXys+c/OUAiApoBzl0bSWbshxIxNXN76OOJmxebNgB
	 +QMJfPlvqkZJPgYcQg7FZzAY79CqQWa0nGN2qhOMCsJboP37oLpwyj1ZhF1E1svOzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LZi1vbZo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 400CB606A32C;
	Wed, 16 Dec 2026 16:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LZi1vbZo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928DC1F01562;
	Wed, 16 Dec 2026 16:33:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438790;
	bh=axPaWjypbD1UFIwww4K1Cte63wz7utrdihFUYaQA4Tk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LZi1vbZo0QK/0X22Um/Vz494qrGYQm8mDGIdrfO6AuAfmVD2/9Pm9eJXWRvdvbCwi
	 Cf0W1ekLSyAtzaYNcIwzN/YjIFhI3S6LWsXbsL4lP4VfYnnumcxSWqBaXZG53bYCql
	 lmiEwExcsdyR0sUywvrRSKZ5DRJDlGE9G8S1F118=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanley Jhu <stanleyjhu@google.com>,
	Alexey Charkov <alchark@flipper.net>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.18 467/986] scsi: rpmb: core: Guard frame requests and teardown with mutex
Date: Wed, 16 Dec 2026 15:45:26 +0100
Message-ID: <20261216145340.261441980@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Stanley Jhu <stanleyjhu@google.com>

commit e0696bf65006d888c713ff54269c7fd32bbe62a7 upstream.

rpmb_route_frames() invokes the provider callback without serialization,
which causes two races:

 1. Concurrent callers on the same rpmb_dev interleave multi-frame
    authenticated sequences on the region's single result register and
    receive each other's responses without error.

 2. rpmb_dev_unregister() calls device_del() and allows the parent provider
    device to be freed while an in-flight rpmb_route_frames() call still
    dereferences rdev->dev.parent, causing a use-after-free.

Serialize rpmb_route_frames() and rpmb_dev_unregister() with a mutex in
struct rpmb_dev and clear descr.route_frames on unregistration so new
requests fail with -ENODEV. Also update the stale kerneldoc note advising
providers to unregister from their parent release callback, which cannot
run while the child rpmb_dev still holds a parent reference.

Fixes: 1e9046e3a154 ("rpmb: add Replay Protected Memory Block (RPMB) subsystem")
Cc: stable@vger.kernel.org
Signed-off-by: Stanley Jhu <stanleyjhu@google.com>
Tested-by: Alexey Charkov <alchark@flipper.net>
Link: https://patch.msgid.link/20261112004112.3059801-2-stanleyjhu@google.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/misc/rpmb-core.c |   20 ++++++++++++++++++--
 include/linux/rpmb.h     |    3 +++
 2 files changed, 21 insertions(+), 2 deletions(-)

--- a/drivers/misc/rpmb-core.c
+++ b/drivers/misc/rpmb-core.c
@@ -45,6 +45,8 @@ EXPORT_SYMBOL_GPL(rpmb_dev_put);
  * @rsp:	rpmb response frames
  * @rsp_len:	length of rpmb response frames in bytes
  *
+ * Context: Might sleep.
+ *
  * Returns: < 0 on failure
  */
 int rpmb_route_frames(struct rpmb_dev *rdev, u8 *req,
@@ -53,6 +55,10 @@ int rpmb_route_frames(struct rpmb_dev *r
 	if (!req || !req_len || !rsp || !rsp_len)
 		return -EINVAL;
 
+	guard(mutex)(&rdev->lock);
+	if (!rdev->descr.route_frames)
+		return -ENODEV;
+
 	return rdev->descr.route_frames(rdev->dev.parent, req, req_len,
 					rsp, rsp_len);
 }
@@ -62,6 +68,7 @@ static void rpmb_dev_release(struct devi
 {
 	struct rpmb_dev *rdev = to_rpmb_dev(dev);
 
+	mutex_destroy(&rdev->lock);
 	ida_free(&rpmb_ida, rdev->id);
 	kfree(rdev->descr.dev_id);
 	kfree(rdev);
@@ -123,8 +130,9 @@ EXPORT_SYMBOL_GPL(rpmb_interface_unregis
  * rpmb_dev_unregister() - unregister RPMB partition from the RPMB subsystem
  * @rdev: the rpmb device to unregister
  *
- * This function should be called from the release function of the
- * underlying device used when the RPMB device was registered.
+ * This function should be called from the remove or unbind callback of the
+ * underlying device used when the RPMB device was registered, never from
+ * a device release callback.
  *
  * Returns: < 0 on failure
  */
@@ -133,6 +141,12 @@ int rpmb_dev_unregister(struct rpmb_dev
 	if (!rdev)
 		return -EINVAL;
 
+	scoped_guard(mutex, &rdev->lock) {
+		if (!rdev->descr.route_frames)
+			return 0;
+		rdev->descr.route_frames = NULL;
+	}
+
 	device_del(&rdev->dev);
 
 	rpmb_dev_put(rdev);
@@ -164,6 +178,7 @@ struct rpmb_dev *rpmb_dev_register(struc
 	rdev = kzalloc(sizeof(*rdev), GFP_KERNEL);
 	if (!rdev)
 		return ERR_PTR(-ENOMEM);
+	mutex_init(&rdev->lock);
 	rdev->descr = *descr;
 	rdev->descr.dev_id = kmemdup(descr->dev_id, descr->dev_id_len,
 				     GFP_KERNEL);
@@ -194,6 +209,7 @@ struct rpmb_dev *rpmb_dev_register(struc
 err_free_dev_id:
 	kfree(rdev->descr.dev_id);
 err_free_rdev:
+	mutex_destroy(&rdev->lock);
 	kfree(rdev);
 	return ERR_PTR(ret);
 }
--- a/include/linux/rpmb.h
+++ b/include/linux/rpmb.h
@@ -7,6 +7,7 @@
 #define __RPMB_H__
 
 #include <linux/device.h>
+#include <linux/mutex.h>
 #include <linux/types.h>
 
 /**
@@ -48,12 +49,14 @@ struct rpmb_descr {
  * struct rpmb_dev - device which can support RPMB partition
  *
  * @dev              : device
+ * @lock             : serialises requests and protects them against teardown
  * @id               : device_id
  * @list_node        : linked list node
  * @descr            : RPMB description
  */
 struct rpmb_dev {
 	struct device dev;
+	struct mutex lock;
 	int id;
 	struct list_head list_node;
 	struct rpmb_descr descr;


