Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868556;
	b=bhQdlx9iXeeZutimIfFWCb6vD6znl4h6KqsN1JAqGSdG3mc7h7JDV0LM5qigrPRMcol0
	 eHK0gY5PUKN+KZPBSbPtpsepulK/90T53OmODGD3TB9zDSkYMedOHwvjk7zSFZ1FDJYLk
	 H2dTWoLoLZz4nN56tFkNRNdxg/DvgQ7TFbbhxSsuBTrSk8pKL8dZuRF2J9N4kobUJOiBi
	 NtglCO0QfekpS1HoIlEstEvY8QZIZixTkqaO2Yy1pPVbZn/fASPnds77xlWSF3gdhOrac
	 dPfRJOnEH5DAgFG7mQU7JaEQKG7SVKwzyafkcunRVBjBsswec1UrhYEil4mpPAmtCUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BWqhDGhoByn3A3E52g3XVeuPdmu2wGZpgBacjJwGwk0=;
	b=uAuFEK8+SPOBAmnk79aN+z/oF6f2cjJuTsXW0CS87KGnaU7AIGr7Nkmg97ASj7c4IqHa
	 riHnPHsNzIoLlwKi5PmKjAcFM9oQzx8WqC07SLwHwxh0lo/mIj/Ymrg8fg+f9qhR5Zqtz
	 hFmYeI4DR9fYlWR5jfUn43aMOvYWh1laXF8hPXLf6OOOICF3tvSMC626vor1f77TdzDo5
	 kwa+BnRzLeuRqH3cWnGvPWHuX3x5xsY/DKBpNDQZwjjgM5mNgOciRNkGnwyg1BFHql3bp
	 WfVEPdWEgNSFAZnm2hGi+APhGdQWSeVvt7T7gWybQgI1xwA7/yBSlWM7j3xwwz+OD6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ztoAAQQx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DBE606A31A;
	Mon, 21 Dec 2026 15:55:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ztoAAQQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E57FE1F000D9;
	Mon, 21 Dec 2026 15:55:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868556;
	bh=BWqhDGhoByn3A3E52g3XVeuPdmu2wGZpgBacjJwGwk0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ztoAAQQxL/ggEo2IWAEpE+DQh0pnzKQ8ukGUj05A8512Zd0OkOpCsAwzxkWqBP11T
	 7NxUk/pWfTac22uZuIBbhMjsMohf48oNGOWZrFtM1YiROviSZcP76fPdwEbrQhk8Cw
	 8Gq5sKdkc2zj8fYsX4b9wd99WaLS0IZbHF80hjR8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 045/359] hwmon: (adm1029) fix out-of-bounds read of fan_div in fan_show()
Date: Mon, 21 Dec 2026 16:49:05 +0100
Message-ID: <20261221155107.061078762@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/adm1029.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/adm1029.c
+++ b/drivers/hwmon/adm1029.c
@@ -169,17 +169,19 @@ fan_show(struct device *dev, struct devi
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adm1029_data *data = adm1029_update_device(dev);
+	/* fan1_min and fan2_min (index 2, 3) use the divisor of fan1 and fan2 */
+	int div = attr->index % ARRAY_SIZE(data->fan_div);
 	u16 val;
 
 	mutex_lock(&data->update_lock);
 	if (data->fan[attr->index] == 0 ||
-	    (data->fan_div[attr->index] & 0xC0) == 0 ||
+	    (data->fan_div[div] & 0xC0) == 0 ||
 	    data->fan[attr->index] == 255) {
 		mutex_unlock(&data->update_lock);
 		return sprintf(buf, "0\n");
 	}
 
-	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[attr->index])
+	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[div])
 	    / data->fan[attr->index];
 	mutex_unlock(&data->update_lock);
 	return sprintf(buf, "%d\n", val);


