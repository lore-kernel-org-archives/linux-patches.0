Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915755;
	b=u6azHfBsy4yEQpih39YIcjZSARphCPmWzyhhRN7oqO3WQxALrfpFxew9akcr1IlVfe0p
	 ++bDeGZsV65u17i/YZ3XubSXvZ5pBZGZXVr9hXNHwRpUbLzGYkGQe0MWOezxV1ZrY/xMd
	 2LEvaKmSuHZpulYVQWTX1Zl+IT/ZFYXWoR6AH/pTbcl6LVKGf8NUMdm+UkCNRB1TM7YDc
	 /FKx/gmfcbveVgntrzer9zBF5Oq9PQY8nStC9ubZrerYGOJZ35b/8In5/rpZrsvy4w6WC
	 W1vL9A3NrljMZpz5lKk8eT3YPoycO+2la5cdwBuRdK4qT17oym1vwVR+2/fyPAmlj3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kKmW1Uc0VkkL4/PggdNzEcgdwCm+lmILGiC91fgYZeM=;
	b=cGXyL1hV5PFF0tCEeANwTTbKYRP5UjeTrAADKbip958Zf2QcUjwmds4MDTPjC6jM949O
	 lK3rkKwRbJUya0F2qe/FDzEcIECQhVVdp8S+m6H6fYy+bOsxGx33VH+aoTjL+zFtZQ6mp
	 +WsOImH1LXwwDxEVe6ESmBsoEZ3TWn1IaSrrpSDGZqTDOB8vlHMyhgyCKcm3H6y7zzfo1
	 cNsP1s21Y7ZVBHKwyhLTY31xjpIHCveAyOhngosYO52TGYqVqw9/OLKrKLoB3q110Ed1q
	 gYS2saxTRPVw2G9BJ700STEUgck3DDsnIph3jNBvsI98iig54CUEihKR2IaSw0Mul9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H2tm6Jd0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136A9606A31A;
	Thu, 10 Dec 2026 15:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H2tm6Jd0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C9171F0092B;
	Thu, 10 Dec 2026 15:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915754;
	bh=kKmW1Uc0VkkL4/PggdNzEcgdwCm+lmILGiC91fgYZeM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H2tm6Jd0oULqKZ4Qaz816w+HHSIiAznrHwaSzvcS2BpiAm6UCoi8eNsaOzSeqbhep
	 Eda0XI36Ozn6KSvqDAaLN2QshLBuC8Y+dxQBiPoah/oY8egLBub02BrRt31fDPUG5U
	 EUBTuaci40mlIcCqNKYaSDAi4wM8KPeM88Lw+MQ8=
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
Subject: [PATCH 6.6 104/502] vhost: reject used ring batches larger than the ring
Date: Thu, 10 Dec 2026 14:34:12 +0100
Message-ID: <20261210134025.968104447@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Dropped the vhost_add_used_n_in_order() hunk since that function doesn't exist here, keeping only the count > vq->num check in the older vhost_add_used_n(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/vhost.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 8fc9bf3783c8b..86a00a4b960df 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2839,6 +2839,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, struct vring_used_elem *heads,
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



