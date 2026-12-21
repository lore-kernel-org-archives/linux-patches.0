Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870163;
	b=2bGmooc6vsvfv8G/R/RWGTTSFrwnxJc6PoNvR8CkNFkX06BSHHe/Na98hWHlvDClu3H6
	 Sq3I6L9vO2f52q3NuG7yyY3U+PQNbyF3kDqKlQjFtaEGAUf5MuJqEzCd1ZU4xXOPX4FsV
	 f5RmyVh96U7YXVJ24dUivGL9TxBDSGFdGE3PP4US9z6nCmjy5E9LOdi03Mq+wlLXIi+9Q
	 yMRUEDD3wfZ4rPskYHDYYF1ty//c4W+aWClV9p591xPLG2N4idQxKZ5+DWjs9lrAbehbu
	 N0/sDR4bzJyUX5pnTQ0G395lEQwaSeppur9a6jYFHqUjmJ21ZYOYUs3W3AdyVDmnzyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nwZpM2972W8q8p69DRaRcP1jVRckXJhCOztBOh5ZjmQ=;
	b=NnyVDJpWa9/zsoRXLbAJB/YXjSNqJsQkjYcGeQijFqoIOQVz812F6YjxpL8AK7NK3xmn
	 QBJ5BRXSvijxEUaZTM4dxz/AHl68UoFzvC0G+amlyCcmSrIR7ggJF1SRbI9lXpE0Uwk5j
	 LCUzgE5CQkthuV5Pc0Gcd2JwQoqYNlZG2rHdyXsd0+csWsaJk5aw6j9GSOKRLmx6wLgvV
	 H40e5BvZJ+cX8lrPUSue5NhvwJ68HYl5+2tByrhzOKIXpDYfN1c0gz2ruHvrqTYAUGxpn
	 Fzp9W8nGG8XR7LWo+m53oIg+btI8RHFNggFBv4YycRsRncIX+4hSOnFsyBxj/oK3WbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AS40d9fi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1178606A31A;
	Mon, 21 Dec 2026 16:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AS40d9fi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CEE61F000D9;
	Mon, 21 Dec 2026 16:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870162;
	bh=nwZpM2972W8q8p69DRaRcP1jVRckXJhCOztBOh5ZjmQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AS40d9firu47BIawJWCGWK/D12AtLR4qCvOJeoG1jkj/wcOkDIqbJ7keJyQnujkPd
	 vmqEEMtNxG1Q6XP0ZSPDE5+EvsNfDIxYlNnsGtMpRvN+EyKrKFdVYWRBo/Zel92HUo
	 WHvqXh9Or0U3+lshcWoVoHz1QuwGDITftff8gFgo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 327/336] hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()
Date: Mon, 21 Dec 2026 16:54:28 +0100
Message-ID: <20261221155110.992250472@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ayush Kumar <ayushkumar2.0ds@gmail.com>

commit da769950efffad05ea688190a8c9ac920067bb53 upstream.

fan1_min and fan2_min are fan_show() attributes with index 2 and 3,
which fan_show() uses for data->fan[], a 4-entry array, and also for
data->fan_div[], which has 2 entries and is the last member of
struct adm1029_data. Every read of fan1_min or fan2_min with a fan
reading other than 0 or 255 reads past the end of the driver's data:

  UBSAN: array-index-out-of-bounds in drivers/hwmon/adm1029.c:175:20
  index 2 is out of range for type 'u8 [2]'

and computes the minimum with whatever follows the struct as its
divisor.

The minimums use the divisor of their fan: take fan_div[] modulo its
size.

Found by running the driver against random register contents with
UBSAN enabled.

Tested with the same change on Linux 6.8 against a simulated chip, with
and without it: UBSAN stays quiet and both minimums are read back. Not
tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: cae2caae7825 ("hwmon: New driver for the Analog Devices ADM1029")
Cc: stable@vger.kernel.org
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Link: https://patch.msgid.link/20261211202751.72157-1-ayushkumar2.0ds@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
[ Ayush: fan_show() does not take update_lock in this tree, context adjusted ]
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/adm1029.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/adm1029.c
+++ b/drivers/hwmon/adm1029.c
@@ -169,15 +169,17 @@ fan_show(struct device *dev, struct devi
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adm1029_data *data = adm1029_update_device(dev);
+	/* fan1_min and fan2_min (index 2, 3) use the divisor of fan1 and fan2 */
+	int div = attr->index % ARRAY_SIZE(data->fan_div);
 	u16 val;
 
 	if (data->fan[attr->index] == 0 ||
-	    (data->fan_div[attr->index] & 0xC0) == 0 ||
+	    (data->fan_div[div] & 0xC0) == 0 ||
 	    data->fan[attr->index] == 255) {
 		return sprintf(buf, "0\n");
 	}
 
-	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[attr->index])
+	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[div])
 	    / data->fan[attr->index];
 	return sprintf(buf, "%d\n", val);
 }


