Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386878;
	b=3iC5mwnX448ea6mHVsKCUoduz44NDqeSqOxg05krpw1rSQx3LWm+zVuUZe3n+M6VUOzj
	 H5T9hRgBS61t4y4JH/zvGjSzRTJH1M50yEP6uNJtTQ4pOLt0KHy8WrT5aQmr9vuGGeECs
	 y9yM7CT35Pc3uHzZv3ZH+Q86TG1rRdFhfVnhB2vwOip46o/GofPxeMSaffGG4pmbDqW4f
	 ZzunYHh6m8WZBcYT/yw75yN6oYCk1N6K/bWoacAHYJh9L5UqlU6qZnYIUmRH9s2fw4Stt
	 8TEyjTkIk3qwX09LjZ0Nw6hr55wZ/Uhzu4IdUr+2LBtIzRWSBfq8jl8obDMqlQnHTSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386878;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uJhkdWTCaqZjaPpuMhS8EZUjxt5pq1ICZWrhDeuXEPU=;
	b=DbZqMW/uKKaNEo9HfOY/OSRDwGh0JE6an5AcMdSkcl4t0nUKrV2r/9L9HFjlADPI+D8i
	 MfyodW9HdC8DDcyNZOuvVAABCWZOyVk4+x/vpwBke/mb+B3Gzu7PToEGb31hVrDLRKaA1
	 JgSj7CEhdKsg/ccqxlEh0KrclQkY6N8IC2iWKcC8t6CZj91XX0HOBGdIg9mT6RZYYX9iT
	 KFBdA/Bgw7vp1XRYjCzXXWmak4V4KoA2fkyOeLQ1oksq5Z0Tj/UnZGvxedQx66w4PQ9Nv
	 Cj2k1oRhBqiTKaGj38WfAwn63EM2v95KI6AvkS1hJG0a2u7qgXA6j2RxSPtR9M4j0Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qsnXXHOV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC68606A32C;
	Fri,  4 Dec 2026 12:21:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qsnXXHOV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4CFF1F00931;
	Fri,  4 Dec 2026 12:21:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386878;
	bh=uJhkdWTCaqZjaPpuMhS8EZUjxt5pq1ICZWrhDeuXEPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qsnXXHOVmc7OoRDFPz/KiSxeJL9lMdvvD8YDHU1jkPevszjhZBVG/X6FBLM8tGTdx
	 wpSVndOMCFRzssLpzNEj6H8vI2QM1v3oy13ZWWGFN3cFAHSldRz50PmsAKQ/PRN7Ht
	 6maKrwZxjIgXU70hYOV1Fp406Nqf/TcOYStNWyq0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 1115/1167] nvmet: handle short reads and writes in the file backend
Date: Fri,  4 Dec 2026 19:09:02 +0900
Message-ID: <20261204100731.233827129@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 1738de07a79b9abdcffe03571c442033b80e7fed upstream.

When the file backend falls back to its bvec mempool, large requests
are submitted in synchronous chunks.  A short completion advances the
file position by the full chunk length and is eventually overwritten
with the total request length.  The target reports success for an
incomplete write or returns unread buffer contents as valid data.

The common completion path has another short-I/O case: a zero-byte
return, such as a read at EOF after the backing file is truncated, is
passed to errno_to_nvme_status() and becomes success.

Stop at any incomplete chunk and convert nonnegative short completions
to -EIO in both paths.  Preserve negative errors and full completions.

Fixes: d5eff33ee6f8 ("nvmet: add simple file backed ns support")
Fixes: c6aa3542e010 ("nvmet: add error log support for file backend")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/io-cmd-file.c |    7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

--- a/drivers/nvme/target/io-cmd-file.c
+++ b/drivers/nvme/target/io-cmd-file.c
@@ -113,7 +113,7 @@ static void nvmet_file_io_done(struct ki
 	}
 
 	if (unlikely(ret != req->transfer_len))
-		status = errno_to_nvme_status(req, ret);
+		status = errno_to_nvme_status(req, ret < 0 ? ret : -EIO);
 	nvmet_req_complete(req, status);
 }
 
@@ -150,8 +150,11 @@ static bool nvmet_file_execute_io(struct
 		if (unlikely(is_sync) &&
 		    (nr_bvec - 1 == 0 || bv_cnt == NVMET_MAX_MPOOL_BVEC)) {
 			ret = nvmet_file_submit_bvec(req, pos, bv_cnt, len, 0);
-			if (ret < 0)
+			if (ret != len) {
+				if (ret >= 0)
+					ret = -EIO;
 				goto complete;
+			}
 
 			pos += len;
 			bv_cnt = 0;


