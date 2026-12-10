Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914323;
	b=s9xgFHdruxWhVK3XO+/00tl2K9OsUzmEd7kohNseHMmkWmeqdUkNhtj5T5O3LdecSIxO
	 acMRMNW9peywpJaFzIdDL6foI2xhrZ3rbrizDMhhYiTrWrw5iYtOqWyyD5g5VUUsYW0d1
	 ondfLcqAnrznUc9cURvd2rAyhjtYJqn92RSIo/fFUXauCzDccjB35/bJ6E0HP/Ub14+tQ
	 2ZY6wunennXF/LhDxUj+STrPEuvE8mzo5HHxJ6qyk5pYvkpb3jhFdu14fW+ai0k9y5QPS
	 kzTliuuSO7KupSV4qQLd4KrgRQZgmHdnBDIBHNR6XZwx/0zGkjs69Scc2KYCCw/uzYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4KNy6yO0ds6w0nak6sLIOQeSAsGHU5jCaRjkVgu94Ms=;
	b=SrLAI3bBLVE+ho8T6GgLg7daKLDwtb2HEgZUwK5EJmsZvbYrXVdj/GTc0qLTgyfJV2H4
	 tomwdV5hw67me+mH8Rm1SUAKXFl3dsvOS0AaVNNhuu2yftk4p+ihMHbvTveuyJ7dOL1ei
	 MqDKXIqFV9YjWMZVw6CjuHYDqju7cOad7+nZkW9uIlOVDQDKAi1CYwYsGNcM+pgNgE+Dj
	 VIek0nrdup7bXWy4U6vauVBMt4VeDSbSR7+yS3doH5iqIMXAeslQjEaKoRrfFwyOaQToM
	 g5zJhCO/TxCcFZ9wkxca7j22a5tw7UuRpx2T9hSIPpMX6Dp9sFu+ZbSHIz8+yVHlqqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x0HJ0qa5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9756C606A325;
	Thu, 10 Dec 2026 14:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x0HJ0qa5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEFCD1F0092B;
	Thu, 10 Dec 2026 14:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914323;
	bh=4KNy6yO0ds6w0nak6sLIOQeSAsGHU5jCaRjkVgu94Ms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x0HJ0qa50e73Opf/qyhqGNnaBw4FAdAPlBe+xVJQyE2J4QFy8uMd+OeFDdNrFpCSP
	 AYzAm7aQHM8TdLXhdrX4IRruxbGr59gv93Ss5gLa33kB5sa5kTinw8Z9b07wUaguLh
	 nEZBFAiHcSJ7FhEKs14Fr8WQOEwz+xoBYZOzHP7E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 188/592] tools/virtio/virtio_test: advance next_reset by reset_n, not completed
Date: Thu, 10 Dec 2026 14:34:19 +0100
Message-ID: <20261210134037.274995228@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Gu Bin <gubin@cmss.chinamobile.com>

[ Upstream commit 8f5c79a95d007c7577201e1b6066f58770fe8f9a ]

run_test() arms the next device reset with

	while (completed > next_reset)
		next_reset += completed;

next_reset starts at reset_n, but each rearm advances the threshold by
the absolute completion count instead of the configured interval, so
the reset cadence stretches after every reset: with reset_n == 16 the
resets fire at completions 17, 34, 68, 136, ... instead of every 16
completions, and only a handful of resets happen over the whole run.

Advance next_reset by reset_n so resets stay evenly spaced, matching
the --reset=<n> option meaning.

Fixes: 264ee5aa81ec ("tools/virtio: Add --reset")
Signed-off-by: Gu Bin <gubin@cmss.chinamobile.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261105074741.2177-1-gubin@cmss.chinamobile.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/virtio/virtio_test.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/virtio/virtio_test.c b/tools/virtio/virtio_test.c
index 028f54e6854a8..b8deca893f122 100644
--- a/tools/virtio/virtio_test.c
+++ b/tools/virtio/virtio_test.c
@@ -250,7 +250,7 @@ static void run_test(struct vdev_info *dev, struct vq_info *vq,
 
 				started = completed;
 				while (completed > next_reset)
-					next_reset += completed;
+					next_reset += reset_n;
 			}
 		} while (r == 0);
 		if (completed == completed_before && started == started_before)
-- 
2.53.0



