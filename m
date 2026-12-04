Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383850;
	b=Tixn/20dBCj4kPca5AB7Bfk6P0WQwYrkl/MXW+W/LRNDwbVVNkEm/cf3AGe3W6i0P9El
	 mdVa+/mq6KHyJ0NQVINLKHLmRML0otbxBJ0AOTwgC6QjYcGG/U3GxnPaY9P+UUeslr7/d
	 HihSShth5vmedZAlpdnjMoYEq5jahARKSl/j2fiBUPJ/+OBfGDw9ehO47Z2QZhI86kJnw
	 Yle2bDKbvuqCP1At1GMEhPSVyYjr7mQxe+94yP21n/sZ3leAx+tAbxv7h3R4A2qTXv1IR
	 IQLFAriADL21PtLMqM9viilReql8uCNriBC4CMoyEZWpAQ2ihEUniDtuwCj3URnSn8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GhxUI1geOuAOPh58XmFQp7k2bx0AMZ73BDjLKrxMtSs=;
	b=wWX8d5NSWyUVeB8/0xE0z71aAFoY833mKTwkbq4R7hDZd3ShObyV/npsIV3vTfM5BtLr
	 BaR+HqmL7XfeKJRF/3CJnmz2hrZU/cAxReZf4WWMew71W9HLR7OeEHk7V8ALVXvsMRjcD
	 lKdbKceI7MnNahcYOzRaFFRt550jwxeXjvqd1c5U4jIFdZyHid/zWdwXxKD2nKbXlosR2
	 jx0fgeJ+4Wl9aVr3V/oQ/pLzcCwI+lnCXdjWr/Q0Hq3mAhJYqRt5ncvdx7Eu2Xnnf3g1d
	 4AUJEsPB6o27MXXDnlhR+KT9UAy9YJg0S8c8THNvHiCpfcHchclgNvkrVoK9SspV2uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qq7qXu0Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58309606A322;
	Fri,  4 Dec 2026 11:30:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qq7qXu0Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28411F000CE;
	Fri,  4 Dec 2026 11:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383850;
	bh=GhxUI1geOuAOPh58XmFQp7k2bx0AMZ73BDjLKrxMtSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qq7qXu0QJUWywYQefSRPA0vG0RvNtKuy3f3bvd+F2x6aA6GX5kImWX7Z3xiDYQDao
	 HDvuPp3lXHmSZEE4ojMrjcSAhskOgPfwzfmvG7qWMEph+aDtv6zazigE4Md06lPAv5
	 Yx+g/cZCXGHbRFbIIdfViti3BVAP8i4z2+evdXKk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Anton Lundin <glance@ac2.se>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.12 394/555] hwmon: (nct6775) Fix swapped temperature tolerance register writes
Date: Fri,  4 Dec 2026 19:07:17 +0900
Message-ID: <20261204100624.684160246@linuxfoundation.org>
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

From: Guenter Roeck <linux@roeck-us.net>

commit 3cc60eb1b9aa07da81593f8f027efefb67185144 upstream.

sensor_dev_template_pwm_temp_tolerance uses index 0 (backed by
REG_FAN_MODE via pwm_update_registers()) while
sensor_dev_template_pwm_crit_temp_tolerance uses index 1 (backed by
REG_CRITICAL_TEMP_TOLERANCE). However, store_temp_tolerance() checks
if (index) with inverted branches.

As a result, writing to pwm*_temp_tolerance writes the new tolerance to
REG_CRITICAL_TEMP_TOLERANCE instead of REG_FAN_MODE, while writing to
pwm*_crit_temp_tolerance updates REG_FAN_MODE with temp_tolerance[0] and
leaves REG_CRITICAL_TEMP_TOLERANCE unchanged.

Invert the index check in store_temp_tolerance() so index 0 updates fan
mode registers via pwm_update_registers() and index 1 writes to
REG_CRITICAL_TEMP_TOLERANCE.

Fixes: cdcaeceb74ff ("hwmon: (nct6775) Add support for automatic fan control")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Cc: Anton Lundin <glance@ac2.se>
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/nct6775-core.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/hwmon/nct6775-core.c
+++ b/drivers/hwmon/nct6775-core.c
@@ -2958,7 +2958,7 @@ store_temp_tolerance(struct device *dev,
 
 	mutex_lock(&data->update_lock);
 	data->temp_tolerance[index][nr] = val;
-	if (index)
+	if (!index)
 		err = pwm_update_registers(data, nr);
 	else
 		err = nct6775_write_value(data, data->REG_CRITICAL_TEMP_TOLERANCE[nr], val);


