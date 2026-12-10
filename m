Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917005;
	b=WtL3xKFvgjpARoQT8kcNTo6D0foTgw8yaoxDKQxJi82gwmzIkmWJHEUqpILEf5tDIjsJ
	 IogtX8jLNryvf5YX2qhwEpaXoabdbXGpNpWCY1efUic5y2xwZLOzRpeNQ7QPc2Ll8tz62
	 elj3hoIUwX4Yepdjx17ttR24Q6iy+PXL+H6jCIpuoFKQwJ9vwGVcJxUXA53Yf9P9+6jj2
	 bJScv/pY09SqVbYHiiGMGZJ8revwW2wTbcHeMkOIgVvzi8A9IBOtp+/5oZOSRhPutTAJU
	 1tXvOawkBby+UFhRBPN2rX0I/HLsHu99VYxytkjakGekFjD6dBRIviVWgLCCzuoK6PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YpOgonwgeCoFuT4628OKR+xIvBZVI9kLDPG0L8wZdPs=;
	b=mIxVh5C2KKMQ8c9qqpam6w/UkzfutAaDAn8NgIYeLYLr/TIZa7oNeRRZpu291Sh1QJM/
	 SISo0bPmeGAKdMV/Xz3p9BzrlRrbRmC8B6QuEFHpzvnMbgzHMz5xqv6BnTts8cGzF0DqA
	 eq0RCgvrRl/WAi7dcTW5dMys6bg0oUZVjl3vJlw8MFUaC4zDvef4tYAHfyp4jrfZEgtQ2
	 Y/khK91+tVNFFOOHYabeC7sItNYcOOcgNUW7AEWBir0hNbDGZazc2DLBzVeeYPYZiMT1A
	 S+NjMUYwJOKBpwAGme+/CLP0XAWFnNd0J4WBIRuRdVWrl6MsLsf7b/HXJzIUltfs6Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s+Pc11iA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78AE0606A31A;
	Thu, 10 Dec 2026 15:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s+Pc11iA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 467B61F0092B;
	Thu, 10 Dec 2026 15:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917004;
	bh=YpOgonwgeCoFuT4628OKR+xIvBZVI9kLDPG0L8wZdPs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s+Pc11iAoIf7B3ZY/7d7EQRVsK2wl0pGsMe6gxOZl8O5sBIjYipdPgkTGHvKZPoOp
	 dFpJJRccbQ0sEMDnqxCcBa7xu9x/i4DIVZjK1R41b/RQwBy6IyOt7KjnSwSLuHyGCA
	 jUhCnB3logHY2hJ/EtRzdVHCry5SP7cLfOONH/Sc=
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
Subject: [PATCH 6.1 077/443] vhost: reject used ring batches larger than the ring
Date: Thu, 10 Dec 2026 14:34:40 +0100
Message-ID: <20261210134022.018320154@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Dropped the vhost_add_used_n_in_order() hunk because that function doesn't exist here, and kept only the count > vq->num check in vhost_add_used_n() with adjusted context. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/vhost.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 3e0ed85898b90..e6feb4c746248 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2440,6 +2440,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, struct vring_used_elem *heads,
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



