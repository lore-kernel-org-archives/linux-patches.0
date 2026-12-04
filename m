Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384619;
	b=oivX2llROGid3RgVNU012s5IIPii6DD8Rb6ePPUCQ8w7rxDdjTui3PgmwvIIRiLLPLEh
	 Sm3B9EWhAY6R2VGLamFQq/k4cJ7UHF7wB37wwh9pP+vJtlFZPXCFygANSIZ0O+exbO1+A
	 8gPWpOvLT5ioo8F/CqIOGVB4z+ZxbU23D/il6xcPK99JieBHY+mwAmSu+4QBUojd9wAw6
	 neqIJ/4XeUvQvxbfitdwhuv1i5A1J9L9846eibFas7VdzsuOKTL/91oO8aRq+uv1n57MK
	 L3l9nDGLicuUrG104EjodfLvmZsEKY698NM7aEoARahi6dj+4/QxlwKkS9TAZ/YMCGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384619;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r/mKC1/RKOn3fO/YwRWRrZ3zxuOtj5DSjP6Cwujsu8c=;
	b=guW3c2apgsyI7ETdDQ99p1lv/etxR9TucASXrfp2Pr+KAyP44i6MavW51hUl8D93mE0i
	 GNCHVBZhmVuQ5EaEM/mRBiVeMHVcYpH55dHWfWE8iXq9aFJJcxsAsT48a6XIJHPL68MpK
	 jnu5Q2iWV8OP1K8m7szLgxK2zlRoPU8flNIcHn/wMis2LIhlfcQ2JMq+8UFWVE7wZeNYR
	 SOPqFP7wwRI5iZQlelbIWCG7R+CKpHL0CIR01G3FYUlkn36tGaf+xxA3LYCiQtWS9Gg7i
	 /bdPrLRvx1c+X6ncUiR9ObTA+YFTso+WVIHiwgAeYhI8+ISyCaAgpeO8VnvadIUVrKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XPD+qEXa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4786606A322;
	Fri,  4 Dec 2026 11:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XPD+qEXa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DBD71F00933;
	Fri,  4 Dec 2026 11:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384618;
	bh=r/mKC1/RKOn3fO/YwRWRrZ3zxuOtj5DSjP6Cwujsu8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XPD+qEXanTWZyzIyjzLmg518kts6IrcG0dwwTFBGd6nsLh+o4UUxXEyfqL2ik/qnm
	 Ke1bx8lyrSF315jm2dy8xUp61cRb4MZRj5M1bDivLFafNcHSc4OzVkS7umX9zTSeC4
	 CQUp5Sx75k8J7ztbih+akKEy62/ankGqiX2ttu7Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mike Christie <michael.christie@oracle.com>,
	Ming Lei <ming.lei@redhat.com>,
	Jens Axboe <axboe@kernel.dk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0224/1167] ublk: Limit dev_id/ub_number values
Date: Fri,  4 Dec 2026 18:54:11 +0900
Message-ID: <20261204100707.906578378@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Mike Christie <michael.christie@oracle.com>

[ Upstream commit 56974c07f2c77d302fc311b0c6b95f45be76a3ae ]

The dev_id/ub_number is used for the ublk dev's char device's minor
number so it has to fit into MINORMASK. This patch adds checks to prevent
userspace from passing a number that's too large and limits what can be
allocated by the ublk_index_idr for the case where userspace has the
kernel allocate the dev_id/ub_number.

Signed-off-by: Mike Christie <michael.christie@oracle.com>
Reviewed-by: Ming Lei <ming.lei@redhat.com>
Link: https://lore.kernel.org/r/20231012150600.6198-2-michael.christie@oracle.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Stable-dep-of: e5c463e5074a ("ublk: publish a new device by its id only once it is set up")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/block/ublk_drv.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index ad1156e36d8aa..547492b56067a 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -504,6 +504,7 @@ static DEFINE_MUTEX(ublk_ctl_mutex);
  * It can be extended to one per-user limit in future or even controlled
  * by cgroup.
  */
+#define UBLK_MAX_UBLKS UBLK_MINORS
 static unsigned int ublks_max = 64;
 static unsigned int ublks_added;	/* protected by ublk_ctl_mutex */
 
@@ -2158,7 +2159,8 @@ static int ublk_alloc_dev_number(struct ublk_device *ub, int idx)
 		if (err == -ENOSPC)
 			err = -EEXIST;
 	} else {
-		err = idr_alloc(&ublk_index_idr, ub, 0, 0, GFP_NOWAIT);
+		err = idr_alloc(&ublk_index_idr, ub, 0, UBLK_MAX_UBLKS,
+				GFP_NOWAIT);
 	}
 	spin_unlock(&ublk_idr_lock);
 
@@ -2450,6 +2452,12 @@ static int ublk_ctrl_add_dev(struct io_uring_cmd *cmd)
 		return -EINVAL;
 	}
 
+	if (header->dev_id != U32_MAX && header->dev_id >= UBLK_MAX_UBLKS) {
+		pr_warn("%s: dev id is too large. Max supported is %d\n",
+			__func__, UBLK_MAX_UBLKS - 1);
+		return -EINVAL;
+	}
+
 	ublk_dump_dev_info(&info);
 
 	ret = mutex_lock_killable(&ublk_ctl_mutex);
-- 
2.53.0



