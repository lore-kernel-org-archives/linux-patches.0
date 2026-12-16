Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443983;
	b=NLn5xDgFnG3s7NQElFpIsP4yBoFQKJ73tz/4UX77OOXDNcdwwoHk9xylsTJ3wy1ZDg5J
	 gMMzlGaXfIOrEl8T9Z6gsK7xg9R7acGh5LrYUy/VBUI5RTHTt9YQZyQhYH7YrDTaRXVO5
	 68y+xxy1XwhbzKbgOCO3CO/APAXWGe6+bw5bbl1atUOJ3j557YUShjYaUxhnRwTFqlxjX
	 D92l70sPyMA4E+0VzaA7YoHV/GM+noGS2xukzfgEkJfWazbvVhNus6gSiFjZk1x5HyrEB
	 QFO2Ab1FymCgJRKaeCkMnETh+Ib74FzpUWRjWShxFeJ8/ETgaExtetKtkwWlDDNke4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443983;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SAfp+SOhik3itxlSXN5ax9nF5vrU0Pk9DccIXo0uEQ8=;
	b=ogqpQxVQ4YS41Z74mSWfJA6xdU7CC0QtZ+z6RclHywLWrUOCxW0jnoZAo5ngAy5S6P61
	 uzEnUoAkykbUeusN8W3Lu/i52LwqLtXRjgXf24U7S7I2K9MG8WXlrKyaYEI0l1AqPKHpd
	 yAgo4iHeLNmIAd5A0wW6WsR1TWatr3UB6FDUOt4pVGacCbEbjp4DMIzV0vc6sBh6MTLHM
	 5ict282Df8JoegQ4W/v4YqwaJachpbEdfe+8e1BXffkJLpZIKowqZTU2jjyoD2x21OaTP
	 mCkm8AfxBi50hoLdCqOOA4NrtZzEJ+PqYNZ7JhZs9KZC34wEYDyn21Hua0WruBwf8IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SLnOXP6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC49606A327;
	Wed, 16 Dec 2026 17:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SLnOXP6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 932B01F00936;
	Wed, 16 Dec 2026 17:59:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443983;
	bh=SAfp+SOhik3itxlSXN5ax9nF5vrU0Pk9DccIXo0uEQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SLnOXP6dcjfcahdrRc0tX7Oa3e4DEovVQvh1JAPuHcljVcWaF24xo0LT7JpsSneiV
	 JKYn/Yyc49CgCEMw7EGugx+eiMICBkNGUAum2MVVzs5SkgOLdNne3cN11400wgquJM
	 32sekHSPyPyuMojDFARm4KokBZFBc5O3z4wBK2oo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 581/631] nvme: guard nvme_strlen() against all-space strings
Date: Wed, 16 Dec 2026 15:52:37 +0100
Message-ID: <20261216145309.664429232@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit 5819086dff9a5662425f45997fc95ca0e62379be upstream.

nvme_strlen() strips the space padding from Identify Controller string
fields without checking the remaining length. A device returning an
all-space Model Number or Firmware Revision, which the NVMe spec's
space padding rules allow, drives the index below zero and reads memory
before the start of the buffer; with an all-space serial number in
front of the model the walk keeps going into the preceding fields. The
negative length then reaches dev_err() as a %.*s precision, which the
kernel clamps to zero, so the field also prints empty.

Stop the loop at the start of the string, like wwid_show() already
does.

Fixes: 2f0dad1719cbb ("nvme: add bug report info for global duplicate id")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/nvme.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -627,7 +627,7 @@ static inline struct request *nvme_cid_t
  */
 static inline int nvme_strlen(char *s, int len)
 {
-	while (s[len - 1] == ' ')
+	while (len > 0 && s[len - 1] == ' ')
 		len--;
 	return len;
 }


