Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910686;
	b=eyYlRc6ALJpy1vd0/z5yV7jt6BCsnzCdtzywjEZv7AMKHiIcw7B+DuAjPiUtoUML0Zjc
	 IFImU6Oj+CxNUfqeiqRSbX/jdIExCNwb5kdtKRWGRbk/p4UDoAjdQWQ2Sh/HKUsK1yzUF
	 SheVSVZUIdnIcKsIi4yLebyhTRwQxHcJoIay1t16baAm+DUyuteiPydjnH2WJumxK0ob/
	 v8gu0V7XyN/gIoOacgmK39BmvKqGUAHJy3J8Yevpb9jRRDCeNJeWYCsaA5iYdttCG4cou
	 PNrqfk/xw6LdlXSPdfDJd8yZUhTIBoIimt6f+a8ts4SWQRzCNNz8KNptZros+5d+nnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=31ZPzW+0IZuqV1W8JGLiCD4jhvGIdEUZuR+1U05eniM=;
	b=eqiuHkpQhPnJzc+eaWOzpZ/U41T8iLBss5CT5nwUlZrCXdpv4kJG7C79LE9CHv/Wc14p
	 khZGBLqXmq0BOfncInOm0/BmQHDJAXm07zzlleF2g0NMWUAAeeTEKRAF66j2pJAsNAhne
	 uXsoJHN/JCc6VyRyvrZB7rvSgaZ+sqQeVp7V5YBH9O8VbeAUvIbMjil/V4cPWVVcDYQXI
	 d3WP/HAez/khB8jqlEz2l1kNPgd3XEoDW5cRLXwgigF1v8xPfxYDGz0lXGhQioI23zPkT
	 WaNym0FQih4E7bYKZyW8igPcB1Ww0SlVJu5E77wmiaFxf2DR+Jswlsg1mLLverQ8fsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lOu7vlrO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BEC606A687;
	Thu, 10 Dec 2026 13:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lOu7vlrO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB3641F00A1D;
	Thu, 10 Dec 2026 13:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910686;
	bh=31ZPzW+0IZuqV1W8JGLiCD4jhvGIdEUZuR+1U05eniM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lOu7vlrOCTBkJRQMFQF/xhczlAIfDEuIXhk87w9dzU1g/tjwtmqcUncXe4JHIhpOP
	 uNRbGFjZgiwrk2XdfA5/zknnfaJAZw/KIajSF56O2CrPO4ur1+BCmGRLRkM2uNmFzL
	 26OdqgTMEhQWyV5Oeqb+3p5hjuNuW+GV0yTV3of0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gu Bin <gubin@cmss.chinamobile.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 162/509] tools/virtio/virtio_test: advance next_reset by reset_n, not completed
Date: Thu, 10 Dec 2026 14:35:09 +0100
Message-ID: <20261210134027.657644933@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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



