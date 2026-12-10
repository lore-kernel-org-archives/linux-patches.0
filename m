Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914035;
	b=lQ52GA1TFrDMwM20beQy7RnQgEiLtkqQquxS+/gYQt1ElE0urYi7MHBuuj9RjBshSZzl
	 u80wHmytnz7/c01dfC1eHilicYflxPL1nGawUpDrLjuQ7j1FXGPwFTd6/9rm1oq78bzT2
	 SgXBmdKfLGkZZrEghB0hwUPNevZ+8fD9p+C+ST4GfRiqI4Dq8vZ14X5GDQgONboxvc2SN
	 9vT1fBKMA2cnCwhFZgXLSJrl+0m1ubQtR4fEwXRnt3T3z2ggE66Dfpz3YUMsT/tKjxkql
	 cHSx03GwXNRzSboOmpVxHTFGSFxAwbeqslFe1ZLaRnluHmtybxoeO5/lneIPLgsEA4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=S3aSyxR6zyb/mP/WhoE2QtcqFNFOxnJA5RlIBqtXC6s=;
	b=1meu8jP7GxvaRivV3MML5sxk7u/B+h6ZjqNkO0KUhL7HOBRN4tpP0POOxN8JXF0V0hVt
	 DHyZ26yvXGLZBDw7HRWVDquc+Wib9BvoQLDpkfsRSYyMHBI3k2ubQrlxv+o98HLiXupfi
	 jW3dWfG1VDBCFZysfhmPugG2rFfGcLZYQ404xDRo+Q2IzwlSvYzv3ItMQAaHP4Yp4s2Hr
	 FkkvEjLrvcB5sgbnjCDyWcOgTN6VOKS1u5LQxj7uL6jieuArmlaoL2wlU0QJdJmax/uKK
	 pMDJ8Z+MuXE2CYlbb0WCj4PlVx0D4F0ntuRoKx68Tr1voZvhETH2LMR4s2vwB9HIGEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rDROwopR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06BAC606A327;
	Thu, 10 Dec 2026 14:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rDROwopR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 632891F0092B;
	Thu, 10 Dec 2026 14:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914034;
	bh=S3aSyxR6zyb/mP/WhoE2QtcqFNFOxnJA5RlIBqtXC6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rDROwopR+SltYhfodVvsh8ijRb2QtXclUDOcH+Kqp7LaCSrFgRcGKbmPccr48JOjX
	 627+z0fl5nU6gSeDKso6DzjbKWdcRlSWQsItTImHNAGO7xJsw/aYwlfio4x+q48iwR
	 PeangSNRf7o7s2zoP05FHQ/4vGQE1l9XHp1fDvHM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Seohyeon Maeng <bioloidgp@gmail.com>,
	minki@morningstarsec.dev,
	YanXin Li <fadouse@pm.me>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 124/592] vhost: reject used ring batches larger than the ring
Date: Thu, 10 Dec 2026 14:33:15 +0100
Message-ID: <20261210134035.581260176@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Michael S. Tsirkin <mst@redhat.com>

[ Upstream commit 700737df3b825a1b9d0724acfc62b177f1e723df ]

A compliant driver never has more than vq->num buffers in flight at
once, so a batch accumulated before used->idx advances never exceeds
vq->num.

Reject used count > vq->num in
vhost_add_used_n()/vhost_add_used_n_in_order().

Cc: stable@vger.kernel.org
Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
Reported-by: minki@morningstarsec.dev
Reported-by: YanXin Li <fadouse@pm.me>
Fixes: e2b3b35eb989 ("vhost_net: batch used ring update in rx")
Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring entries")
Cc: Jason Wang <jasowangio@gmail.com>
Cc: Eugenio Pérez <eperezma@redhat.com>
Message-ID: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
[ sashal: Backport keeps only the new count > vq->num check in vhost_add_used_n() and drops the in-order hunk, since that function and its dispatch don't exist in this tree. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/vhost.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index bacb48308b084..e6382daf4de38 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3037,6 +3037,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, struct vring_used_elem *heads,
 {
 	int start, n, r;
 
+	if (unlikely(count > vq->num)) {
+		vq_err(vq, "Added %u > %u used entries\n", count, vq->num);
+		return -EINVAL;
+	}
+
 	start = vq->last_used_idx & (vq->num - 1);
 	n = vq->num - start;
 	if (n < count) {
-- 
2.53.0



