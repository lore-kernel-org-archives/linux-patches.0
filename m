Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384402;
	b=y5JNsd1UTHto0JsTTGn77Zf1oTx5ix1CDxA5ZGZiGJsaauBkonukyn2dbCb/S6gDcgUC
	 LvIiYEjkgAeWxp8hhLzAyp4KTi0pJeJQXXdn8RC4duNxS/xS0oMAYBYpxRFWVMSQX6eCZ
	 lcrzrpkMbH7yHhRlgIbWUpHdsS9fLGb1ArzR0FLIDEET7qzS0rdD4tNVvRk940ohHIi7H
	 OebDkW/4H3OmTpPHNgGe2GpzP1hY5kAqKEl7yv4BoWLchIwyi4RXVMCiCwZhXgJ9CngGH
	 GIUtawomG2iBuvldoBCjZ4ZVko1Dsd9iTFcFz1hrojBbwVl5ehEn8nGw50CwBinEiKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jk907zjCr5824kjWtY4dju5gVLN77LlqN7spHgvJoEE=;
	b=CZbKcvWHUG6985ynIDhCFJq6O/QYN2B9YpfRMt2932Naf6nzWl03jZaeFtal1M+PPOOP
	 fXOEjNvJW13v8HPT8nHW1cmLst5tlJbV2qk8ne74j0etsLpIUpa4/IBeT7ECFZh5M0fVh
	 TbejSxnVkurSyRPYjVBrQEl5ZxMOZ+sfE5AAt7GT85+Taf71RrAVWHS9R4vNlj9URAegR
	 MBDk3WvnPOyswcmzGW0WKEKUUB8BJ+EyRXbfanEaav7azxAV3i8Rr5JANXElRqasgn73/
	 epfLxU3RqA1wulTt/SqyMK0cvCIfMYlE2JkNYWNMa5t0F51mAYIiwRJY1AZCzqc5zqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sJ36zD4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6D2606A322;
	Fri,  4 Dec 2026 11:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sJ36zD4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 243B01F00931;
	Fri,  4 Dec 2026 11:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384401;
	bh=jk907zjCr5824kjWtY4dju5gVLN77LlqN7spHgvJoEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sJ36zD4HwfjYxgYgjpjJ0QbG6n6gEKugixuqWv+aY12uORza/5XJglZdzGrVbMfy1
	 s5agWsOc+NkWNEuks4JKVG8KxUAiIFY1BGbjvwkuCYfhRzB+B31Z4kRuB1JVHoonQv
	 jhcrZgRFCvAyGSy+4DBNxFN22ogMpp/MzXMGDF5Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0133/1167] vhost: reject backend enable without a kick file
Date: Fri,  4 Dec 2026 18:52:40 +0900
Message-ID: <20261204100705.551870191@linuxfoundation.org>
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

From: Linfeng Sun <linfeng.sun.dev@gmail.com>

[ Upstream commit 509f6bd229e94fc39506e01be692c4aa22338b49 ]

Enabling a backend without VHOST_SET_VRING_KICK dereferences a NULL
vq->kick in vhost_poll_start(). Reject the request with -EINVAL.

Fixes: 264ee5aa81ec ("tools/virtio: Add --reset")
Assisted-by: OpenAI-Codex:GPT-5.6
Signed-off-by: Linfeng Sun <linfeng.sun.dev@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261011-fix-null-pointer-in-vhost_test_set_backend-v1-1-60b2f12d64c6@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/test.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/vhost/test.c b/drivers/vhost/test.c
index 42c955a5b2111..997f869284377 100644
--- a/drivers/vhost/test.c
+++ b/drivers/vhost/test.c
@@ -281,6 +281,10 @@ static long vhost_test_set_backend(struct vhost_test *n, unsigned index, int fd)
 		r = -EFAULT;
 		goto err_vq;
 	}
+	if (enable && !vq->kick) {
+		r = -EINVAL;
+		goto err_vq;
+	}
 	if (!enable) {
 		vhost_poll_stop(&vq->poll);
 		backend = vhost_vq_get_backend(vq);
-- 
2.53.0



