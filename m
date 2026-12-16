Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445571;
	b=XsskIFsuIOaUT2VZaMcOIcNlAWjpt0ztz/0Qm0YllywlK7o+d5eOIOYi8SvMkGZ+Ww7Q
	 lUI30HUNQl0TLaP3H0ycRFDchTKgDkm1/SyK98Tx3D81s/2TSYOrRVDYGrvCsexI0DaJg
	 Qr3PE2WMcIeCen2dpEP8a3aZlo3Dx6HA/zKkALjg0hzaXQVOyqCJE9zSfzkpOdjxD4XIu
	 0FWoyY84GlfL0Z8Aboesjhfh9JH1zRxuCn3OLyYc2YkV3Ddni6gWYxXwoc4h4MS9fHF5y
	 z8JApExZxvCswgyOOCN5qBww1YoWTC509NGNkHbvABq9sZoxq6TdNd9uNBhzTraLvQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s1yFc1q08bm8Hx2dVOH2swoYE2SiHKL15tYSDzAHCgg=;
	b=uBv/OI9ebSSPZOnEn+Bp+sM9LsP5DbAqkFQr0b0bqmo95byBNDAjnKDMR6HhXJRWf0mJ
	 pyi1r/uxn/we7GRes7y0juWZCiYnXUyA0Z2zsOQqG1Fw8MFYYmV0VLpKA/SNGa/kwGyJE
	 PCpu3GBv3WYbDb3N3fuujEXn3QnqjexSwMlIYHcAuMaGXJSB5OGoryQuMx+1HPB8R1ISe
	 gwFTOlpqRUWUQrdOBDJEWaEX7XqiaRX3NOiDP1O0QoZARf//xzMnKMM8EjcDg9aQV2/IJ
	 8aFEx0RTc0BwkykVLFMoNSOGbwETreZ0HDHc46jpj4eSBgAeLe9Q3mCY9VJlELJOBKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lDxY7Fza;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73EBA606A31D;
	Wed, 16 Dec 2026 18:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lDxY7Fza
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5CA71F00936;
	Wed, 16 Dec 2026 18:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445571;
	bh=s1yFc1q08bm8Hx2dVOH2swoYE2SiHKL15tYSDzAHCgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lDxY7FzaZcqw4yA7zmN5qTSi94omkRRZqzqR99qsCOYHSSvlUc2LN7BINo9cwwEDY
	 zWMsvq5VYkwvh0UUpwI8y1XGRV+z8IQoJcyWrlUvHlLU7lc5TlAAmTwFdOIY/K8+ZB
	 mwQgyq87vo5rIE7FsZCMHqzPnkN1f/szUw6q9+uo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 509/540] nvme: guard nvme_strlen() against all-space strings
Date: Wed, 16 Dec 2026 15:52:46 +0100
Message-ID: <20261216145300.273566527@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -603,7 +603,7 @@ static inline struct request *nvme_cid_t
  */
 static inline int nvme_strlen(char *s, int len)
 {
-	while (s[len - 1] == ' ')
+	while (len > 0 && s[len - 1] == ' ')
 		len--;
 	return len;
 }


