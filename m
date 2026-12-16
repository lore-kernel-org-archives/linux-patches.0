Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438770;
	b=M/cnNcpUg0TZX3jaMKi5pwU1YDbI7ihVwYuKA6kC+fYJtIaRbwT4Ghkz1RKrzwLlhFM/
	 nSPlAO4+ZE+Z+9RRRiyYI7mp7HY1LyVzw6ijukKiwMZEIvlNFSH35+ehvclzK8QupFBHn
	 kMdoSP3jPctjh3BlmqwflKin6dflfzEU7a96q+MqmOYKBOtmvdo/tmhQ5uAFwfSSiQP0a
	 CUeoUA4X/ehZ83JjAeaz3lUqhYRmJUx5odnXrpQi5fib1l2WkKL6jbIBlnHvwZ+6NEJFm
	 qsrhB3oTWUjGk7BzoE3g9KuCewaAUILQhMZBwxlqXQFikU0eT3KaBfInkPJROvHynFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LjI6oEcaaCl3uKDHlzlKqKobb4nOXd+4upmEZ4TYpUM=;
	b=hiWbIea6XH5Dpse/MmTKLH40dyDCjBtKcVJIfBG9REj8kqFIJ8vP6I98o1zo/yYI3yBB
	 tO5OXyMY68zO1Li42ftGURvSIozScNdQh9Jq0bE2YgZohWdl+P+ESYyQoWA3mu9h7wdad
	 xHS3P7eH+BaKUGbA9zgZ2dYVhltIlDQSrFQ7YklL2ltTbHPY/qOvayFFFbIAhBVLEPEaC
	 V+315fS06RlxqC7iMZ34c1Y0Om2xIMl2OQS1ENRsmRXXd1TTellnENKqOpKrJb0psheaX
	 E9JwKtJLbYs282lrP2I/KnY5iiZ8Rr+L91LOseFLPN97w65oQHPnJ3pdcrlvAYE2ejQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=defX8QMX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF24606A31D;
	Wed, 16 Dec 2026 16:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=defX8QMX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F04DE1F01568;
	Wed, 16 Dec 2026 16:32:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438770;
	bh=LjI6oEcaaCl3uKDHlzlKqKobb4nOXd+4upmEZ4TYpUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=defX8QMXuqOmO2eZFD0rDxFb7S+NNgCT1coPnjjscuP/I0t/4vHphHKJ2lcT7Zc0m
	 1ATsTY/MeIQE/ztctm0zdk0uxnyXHJhvEkFs5f5+IH5OUCdTJjK5PTeSvUik6EOX8s
	 jN7ECZS5WDRxL7VRC9Nt4JU3r49zfITXRePd2lMs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pengpeng Hou <hppiscas@163.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 460/986] hwmon: (ltq-cputemp) depend on HWMON=y
Date: Wed, 16 Dec 2026 15:45:19 +0100
Message-ID: <20261216145340.102820648@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -1170,7 +1170,7 @@ config SENSORS_LTC4282
 
 config SENSORS_LTQ_CPUTEMP
 	bool "Lantiq cpu temperature sensor driver"
-	depends on SOC_XWAY
+	depends on SOC_XWAY && HWMON=y
 	help
 	  If you say yes here you get support for the temperature
 	  sensor inside your CPU.


