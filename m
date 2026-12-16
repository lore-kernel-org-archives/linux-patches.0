Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435087;
	b=o6kbHOqkOQlV9soHC8GPaVZSdzJT3IB2gjlpViEsbzjnZNrR1Cs2oyMV36yP4tIjEmro
	 +/Mesl6UGsi87t+1jgBNHfmHOGjCd9Lu55Alos8g+oWSuWV5bpk5rL0K/xzAtHvRWoZgO
	 sYpCJTPinCtYQGvwFqrfYtyFQpnxX7yOVGvVjpKpqOtGbc88cca9t0XA2QT6fO4ffBlb3
	 fSUEmgFvN/bUb1/9I0rS0xdM8l8VGniLfKV64Lgwiqr+PyeWZA+AR/ZKoTVSFmsOx+Z1N
	 dC/HzSvEyFUSgdsd3JxfLMy1oOu/ntl6IFUwdmeCaI99AHk4j+vvmbK/9UzBKUc+5Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ibGAd1svzjMi6sb7ryZpWW41/tKbtCYE5ErppSgpW8g=;
	b=b3jARIk6wMeLEWgrcOM/sJF6G9J+Jnqn/kpG1Kbitfg2cZg1s5w/AYqTc+nYR3bj9Nxt
	 usml268StxF9mBC5jX9FIqTeN67GcGcc3mtMy6Iu0b6YwpcaD9zpSYf0egB3fAKzEcpv1
	 /SmDbuYWH7Pg/IYSPsgCrNb+cOhwft23Rvcnc/VBgKtQS1yhklSuta5pSQRhmwjBe4xlW
	 q/gKpKRy9lK6S8EHoNwP0hNhIw0s8H7pLZnqAbPGR+Pa0ga5QF6fPNN5kgSrnmN4sNkdk
	 oKvkaF4OwOsEPKHk10ihew+JEJDecZunM1WCvo1cW+rznXRcppnSmeMkfzTHDR2knTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gZnKHuri;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CD5606A322;
	Wed, 16 Dec 2026 15:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gZnKHuri
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6B6B1F01562;
	Wed, 16 Dec 2026 15:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435087;
	bh=ibGAd1svzjMi6sb7ryZpWW41/tKbtCYE5ErppSgpW8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gZnKHurirnmdgAe37HRfo2+1ZBHZXmRK9T6cFQ3WzwWmjNMrBgTWf8kLcD6GB+Rx/
	 mTEmCQBn1mUSnLV/G9OQUrrpRMd67HxBovnF3n3WCJUAAAJwRpLcP6lWScUYkZi8bm
	 Yyd25irn1ClZLsJVxA9+HLKYPpoWGWtknXvuHMKk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0537/1124] hwmon: (ltq-cputemp) depend on HWMON=y
Date: Wed, 16 Dec 2026 15:44:38 +0100
Message-ID: <20261216145355.954563944@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Pengpeng Hou <hppiscas@163.com>

commit 76a954d9a215edc64a394bfdf3aa5091f4438c6a upstream.

The XWAY temperature driver is selected by a boolean option under HWMON.
With HWMON=m the selected built-in object is not included by that
directory descent.

Require HWMON=y for this platform driver. This avoids advertising an
unbuilt sensor; it does not implement a loadable XWAY sensor.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 7074d0a92758 ("hwmon: (ltq-cputemp) add cpu temp sensor driver")
Cc: stable@vger.kernel.org
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
Link: https://patch.msgid.link/179634928168.74470.5781132422211450535@163.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/Kconfig |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -1215,7 +1215,7 @@ config SENSORS_LTC4283
 
 config SENSORS_LTQ_CPUTEMP
 	bool "Lantiq cpu temperature sensor driver"
-	depends on SOC_XWAY
+	depends on SOC_XWAY && HWMON=y
 	help
 	  If you say yes here you get support for the temperature
 	  sensor inside your CPU.


