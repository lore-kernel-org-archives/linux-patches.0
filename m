Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384062;
	b=yVTcVZ93sP2Ym/COV21P98RrezIiWiR0bFCa/VsUc+VsLfmJKyjdxGjtHs/1PdDTx1SO
	 7q6LNnNK+g1ACoa1Y5F59zZ+NR0hXZgHOz+wqt8R24tsNaLjiEqlR8T/HccKZL2uTIddy
	 Q/ab4jZVO/6Luev6HJuXX6cHfrGmd0+4uPswBRZrGsdCPXLKmwbkimvzqBJWpHFdwJ5Tj
	 0EDVid3ed65Y38kKbvnJpDvrtt+4YJ3FaaVLF1QdvcdQCrZZok0Ce6iKs2QkZUGJaHvBa
	 ceP6VNDFieLXDzwm6GLzOJCM0b8udTQOsU7qtQfEHMbhhEE9R4vM722zWXCV+82AmuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+4cIRr9YP3hR7/uxYWPU5o/hzuJ0ELL0mxbuwu/aqW4=;
	b=MLtmDczvLV7LuKbtePr7joloORUUYwWatlxTc6UAtqy+MBiYvd4vrdvepm/bElSjCOXZ
	 jDOeyk4jAKpvecWgiVj7bf+2yp+zk0O3OtUjFZxec7h+JDMCEof+UO62kykOnzc4UzJhQ
	 7pPOsHb3/2aKA8UEX58FLCsZBUdWt5A8gOGg7wOGNaQo5ZW3mPtxqRJWy5/QrqoyrS1Zi
	 O+/65yvvM5tz145kzpa36gYVD6OXQXlRcWAz3trN4zQIc4ApyH9j853y+oSrd+HFLyu9i
	 mPIG7JW07QWGR3Y1yyzrGAL0CBRUdWInesKL/f1DanF8+g1R+NnMo6p9DBh+CpzDmGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jh2XZ4kB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6621C606A322;
	Fri,  4 Dec 2026 11:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jh2XZ4kB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D04121F000CE;
	Fri,  4 Dec 2026 11:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384062;
	bh=+4cIRr9YP3hR7/uxYWPU5o/hzuJ0ELL0mxbuwu/aqW4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jh2XZ4kBkhaQLPW1gWi0dwxCerqPZwH2dL3IKDjucey48mTpiVXFs1d4cT1kPckKP
	 Yy8HA+QKO5QOi/+sRLWzKlx9TvGTRWi5ydaA9KesBcaEOAnD/5d/vahs7Oq5DGDV2i
	 a8gTbrA+YIfJJYMCEVt2CRgj+Emc0GSl2eTVS0xs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.12 479/555] nvme: reject invalid reconnect_delay sysfs values
Date: Fri,  4 Dec 2026 19:08:42 +0900
Message-ID: <20261204100627.434677036@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit f92fe8dea19c743eb9e4d998ae0384344dd40091 upstream.

nvme_ctrl_reconnect_delay_store() stores whatever kstrtou32() accepted
into opts->reconnect_delay without validating it.  The nvme-fabrics
option parser refuses reconnect_delay values that are zero or negative,
and the rest of the driver relies on that: nvme_ctrl_loss_tmo_store()
computes

	opts->max_reconnects = DIV_ROUND_UP(ctrl_loss_tmo,
					    opts->reconnect_delay);

Writing 0 to reconnect_delay and then a positive value to ctrl_loss_tmo
therefore divides by zero in the kernel.  In addition, a value larger
than INT_MAX is truncated to a negative int in the assignment and
silently bypasses the checks done by the fabrics parser.

Reject zero and values that do not fit into the signed int field.

Fixes: 764075fdcb2f ("nvme: expose reconnect_delay and ctrl_loss_tmo via sysfs")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/sysfs.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -478,6 +478,9 @@ static ssize_t nvme_ctrl_reconnect_delay
 	if (err)
 		return err;
 
+	if (!v || v > INT_MAX)
+		return -EINVAL;
+
 	ctrl->opts->reconnect_delay = v;
 	return count;
 }


