Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385773;
	b=p3a5WsiWTv5Zvx+jfGj4KulKyl0Tf4NDhA/dPQfHd8+l1TlAtZj/61ZXcXGKrVMts5sx
	 0u4gLEaLwA1ZifQ4xEtF23H8m+1amFB3Sq1Kpqc8K/IO19iSAlOkt6oBKwNgcxKpZExmV
	 2qrI96/O3DGjArUqX3ptLQvuUiU6rUIMx2gcXyB6OScb2/tIPprjWDdW7EZ7XG66HDEtM
	 e3X542yUqQh4B9R10p0/ulxATiGb41tUNzxvv8eMws2RsmAdPoRQSDuXzkvTXR5nzfT1t
	 9LV/0iI1FnN5Mso7Zk9mTw1ji6L4MYBfmHlrLdhZCqcsUxfBeF6fRVuLL3BIyI6bi/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8uNdJHE/IT8l+SBQUesQ6xJSk82cHmsxQna3wHSBckQ=;
	b=Cb4JmX5SRCdZy4PxEPn7wBM97akqbBo7nsMQd2usNmmIwM+X6Yn7uYCZjJEq0YIz5uN9
	 zSE+s/0TJ8pa5PkxMN8EUoQZUKStOl1Vls8+fxI8J7GAGRluMB0YbGu7XEPm5tYxvhRYC
	 3dgXPA3yULWSUiWpTOnkmfCtbjcAxGq97MeTNChE+QX2DGNgx4IwhaHg9k99L5gnqB01k
	 t3xLEe98EYUDHT0GLiOCvaI2S6Rhjay63LavPNmz1oAxkbynoEi51pwwHh0AOmL+DLKWl
	 hnF5KmpJGU+c6R5tF9x5EdE70Dge49GGnhLLOVz6y60XR5stcOXbBS59IAMJMRWvdRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CiiWgVCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B695606A33E;
	Fri,  4 Dec 2026 12:02:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CiiWgVCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E1311F00A05;
	Fri,  4 Dec 2026 12:02:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385772;
	bh=8uNdJHE/IT8l+SBQUesQ6xJSk82cHmsxQna3wHSBckQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CiiWgVCboYV7uVRc0n+bj2oMiY2V2AXc7do8u2Ig94pVb3yp2AqqMyhW3pbC1tY3+
	 Z/qXSDSKCG1Bv96neTEPwk1r6ZxQSplMLihrlN6fz6/DWFo4vlOqFaOy4WC/KXu/Ej
	 8F7Bu0RpG/u/UaENmWvRgwuOjYLh9HBduVqwapQk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiale Yao <yaojiale02@163.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH 6.6 0689/1167] iio: imu: kmx61: reject duplicate event disable
Date: Fri,  4 Dec 2026 19:01:56 +0900
Message-ID: <20261204100720.011751436@linuxfoundation.org>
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

From: Jiale Yao <yaojiale02@163.com>

commit 9a60b35fe45801d45454e1efe90569c9cc6ea736 upstream.

The IIO core does not filter duplicate writes to the event enable
attribute. kmx61_write_event_config() already ignores repeated enable
requests, but a repeated disable request still calls
kmx61_set_power_state(data, false, KMX61_ACC), dropping a runtime PM
reference that was not acquired for this request. This can underflow the
runtime PM usage count and trigger a "Runtime PM usage count underflow"
warning.

Return early when the requested state already matches ev_enable_state.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Signed-off-by: Jiale Yao <yaojiale02@163.com>
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iio/imu/kmx61.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -946,7 +946,7 @@ static int kmx61_write_event_config(stru
 	struct kmx61_data *data = kmx61_get_data(indio_dev);
 	int ret = 0;
 
-	if (state && data->ev_enable_state)
+	if (state == data->ev_enable_state)
 		return 0;
 
 	mutex_lock(&data->lock);


