Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382844;
	b=rDCbndIpHqkOCveylrO+RkSJba2ed5RiV6Xlto7RAhKkqLcbDOSO/CEXTFyGXsb7XAGi
	 dnpOX7YGXow2MnZfcdlp4gTYZCyfemoPaeWex4ym3MAH6XXe0K6fBDtrA1H4wj5LP0uN/
	 LUhTSp2apCc79//bfk3HoMzJfh0dPTUJUR4mRsQMK5hPMmPabcvM6euGUlNPapDcg9+Sw
	 AlurZGgsHEoi5Wr7AI5eJciaJgCJN7DjXlqRdNyyFurC0ChE8mUFPAV6j7gOXEtQWIcCV
	 LGC1NLWaOgW8lxMYNTJwnQX1FdkRXZf9g6HR6rhWfY7WszcTaSL++YxUGRsrCgGz33w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382844;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=W6NhozgSD4udUnuMaxLOXd0uGpsHYEm41VejEVKJr5k=;
	b=mqr8CHdqBvoK62ruNvdb0GJUJYU2MBTo9BFkELTHsWUGJCl0Q6DgZH7Fl9bgYgl9LyQp
	 ei7aglx/yQY3gWRd70X0/OqtROE271jWIr1YnHO3idKuAQSmWfcjP80R89/oIWM9pwEk7
	 +7X7JPRe1ICuZSJSEVEKmF2IwXp3fCoBXiVijc4k3Rk6mTBpq8YVA9O+K0LYGiZLou8r+
	 MSW5fhQRJb1JPzm+w0/Vl/6tv9+A2STDeLo9NYETIB7HYlTWe1C2ehLqvqeSr8JYTY0Pr
	 w2eGbWv+MO9ip9gPzoSREl8mnnL8LaqhBwz3XfdZxppwwoKP7lE7h2RczQ2s3e3awLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zF8o9crD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27196606A322;
	Fri,  4 Dec 2026 11:14:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zF8o9crD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4472D1F00A08;
	Fri,  4 Dec 2026 11:14:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382843;
	bh=W6NhozgSD4udUnuMaxLOXd0uGpsHYEm41VejEVKJr5k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zF8o9crDg1La2Q7e8emjcBXKADJNqhxzLyRlBmqikCYllrOFA6XErgbP254PeSH4B
	 yXf5C7oil2+YjcBu9XzwdgWXyUM4BrPMq4g7H1Pmw1qIf0mmTpiSqDdT6wcEFPeP6i
	 i6as14gfld+Gmx7ONUytX9jKqUPZurSeL6iW3LXM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Seohyeon Maeng <bioloidgp@gmail.com>,
	minki@morningstarsec.dev,
	YanXin Li <fadouse@pm.me>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>
Subject: [PATCH 6.18 619/703] vhost: reject used ring batches larger than the ring
Date: Fri,  4 Dec 2026 19:08:38 +0900
Message-ID: <20261204100644.252169761@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Michael S. Tsirkin <mst@redhat.com>

commit 700737df3b825a1b9d0724acfc62b177f1e723df upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/vhost/vhost.c |   12 ++++++++++++
 1 file changed, 12 insertions(+)

--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3131,6 +3131,7 @@ static int vhost_add_used_n_in_order(str
 {
 	vring_used_elem_t __user *used;
 	u16 old, new = vq->last_used_idx;
+	unsigned int total = 0;
 	int start, i;
 
 	if (!nheads)
@@ -3139,6 +3140,12 @@ static int vhost_add_used_n_in_order(str
 	start = vq->last_used_idx & (vq->num - 1);
 
 	for (i = 0; i < count; i++) {
+		total += nheads[i];
+		if (unlikely(total > vq->num)) {
+			vq_err(vq, "Added %u > %u used heads\n",
+			       total, vq->num);
+			return -EINVAL;
+		}
 		if (vhost_put_used(vq, &heads[i], start, 1)) {
 			vq_err(vq, "Failed to write used");
 			return -EFAULT;
@@ -3195,6 +3202,11 @@ int vhost_add_used_n(struct vhost_virtqu
 	bool in_order = vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
 	int r;
 
+	if (unlikely(count > vq->num)) {
+		vq_err(vq, "Added %u > %u used entries\n", count, vq->num);
+		return -EINVAL;
+	}
+
 	if (!in_order || !nheads)
 		r = vhost_add_used_n_ooo(vq, heads, count);
 	else


