Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389491;
	b=xpZOroMVoa/bjaHAFphFipzhH+07Kq0VPkWSW/xT+7CDBKSJYaHdVmqLTGrASDZ5F/LU
	 PbZO2s4814UGnQUl3dOmlNNk/FDSWKpNJqZdbyaFCx7GJDI5iA6xKDrrf0gAtHmIV4GCx
	 q6DzP1rVh9SPAmVVf5uu3KPdq54afu+LQjDVtHHJ+Tt4LH0DMtT+Po9xQOPgnpdbskVrt
	 SxBFwZVY+LpUkJQ09lQ4XL41uO6a3VjVR44x8R6R1wvT6MFMUWcJZ9bAYPCsG6/fh+/SI
	 xf9YAi8jMEtSdoJMo8Zjms8xC4MwLSfSAQesmu0W4ZKe02XSoMwa9PTly6vwJkFt4rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YlkDGueX8Byzf+Ch84SAOnATTMi6fhcfWfUOo//0xVg=;
	b=3d38o9Tc2PX5U/xp4onglcG/qSxRfjtw1fQeYW3iRp9VboA8DFVNd6KOITapONiD+QSE
	 CHusv4ZKBeHsUo2KMqbI2ypf21VsUG+wo4pYBn9cXNrVsCZ+JU2xvJTAncqnTEfBYSQh+
	 luZhH4cy/RV2dumVN9s6rEYJAtVI4nhd3QUWB/Z2bwbtnClBtaEp2jG8VFAToCYR5CYZH
	 iEscoFHtligQ1jK+R+Au0r3Z0x5cF9zRDuabfnifPorN7i0knwM0hrjv8rpwLZA2CVeOl
	 zlmyTCCBW3cvpQdq1GfIqO1oBxNDo94nXoMYovVknYymfItVYh5Dz7qLNfh3tmLrzNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cUyl4hRV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4FD606A322;
	Fri,  4 Dec 2026 13:04:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cUyl4hRV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1051F000C2;
	Fri,  4 Dec 2026 13:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389490;
	bh=YlkDGueX8Byzf+Ch84SAOnATTMi6fhcfWfUOo//0xVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cUyl4hRVdrNiNLTEjc+aT95+DCuotJBXcA4L964gmtTTkYJSWEkoLZJ3pzm4TxtY6
	 ysIwTtRCxlHSEDB5ofxdqrb9h4eJZXiBEZo1F867jHdJflry3JAqdBRKwgd71jI9UL
	 S1p3Lqn4NRTVnmcc7IJ6SkPPFTTOOdkCfu8JpMiA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 1010/1059] nvmet: handle short reads and writes in the file backend
Date: Fri,  4 Dec 2026 19:09:01 +0900
Message-ID: <20261204100710.144509042@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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


