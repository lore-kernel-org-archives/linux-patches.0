Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414846;
	b=mJRUB9FMIYWY2/EZSSABc/VlSUdKkGpJX6ICeEe1BTzMpvomlqSr2NRpsVd2pfGsM2f2
	 UR3Ir71CsAmi98LO0h0976Vwu2IKCGzRtJOUDZvEvqrhUwJQ0rtjRNcPz/J+9mV49kjq2
	 mXo+/oHDa+e4jg8MXGfxCfqww5m8w6CbgKoqhWouPp6Q4lviN38HcvOQBQ3ibfzhVdcrX
	 S522f1Tn6j1jY+pTtswY4F6dTElx4hd0L7XscK/hQB8XvuhlFE63wBhCzr8mFIkGkcuMF
	 d139olHIyGoeT384415l1td0stLfhMoZS9nOx/tf88f0A1rijNAY0yplMmWq79wQ3yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414846;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MjllkIZUawww2CxjdxVZMgMgzR/YUUiC2LZbll8Z3no=;
	b=Xod3MVf+w7xTHjJFhTrCNfY5uO6GWeXX3UIQWeQtyzuno+CzNAzAkdQpwfeVk3i88Tps
	 zePZ46t5mEywFTV1ZZiDVL+wN4habolJyBdixIu9mATttNA/ZZCAHvsr1SpBXB8l+ZzFz
	 +7Z2rTFDU8t+Owq/9Fnx1JG3pAiIvGkV5uZapw4aHZnCdCGTiLU+BDK+he39h4SirbrJ+
	 vk5d/GH735SjNdrCuRy9wlMdPa426QPyGzKUGfO8Zp5cuQChm6rHdgIBRe0Uaj0t1pnUT
	 AsJ2e9tVY8KacYLgXXvUq6ja2XYXHgYKevYYYz51jWeF/ZOfmdQHzAXx63Qse03jb7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iLeaNhS2;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 658A0606A33E;
	Fri,  4 Dec 2026 20:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 658A0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iLeaNhS2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=MjllkIZUawww2CxjdxVZMgMgzR/YUUiC2LZbll8Z3no=; b=iLeaNhS27r2TwzZRgboPk1J9g5
	T7V4aFoofKKMiFs7RSUJIq2T69RkjlIhYdDrj+ZZVcFrpYNUja2AYyoO2+BFS7xbO5mI90dAXPpWQ
	WndiadedXjfvT9YRpH8nlAB36otVyFf/Mxzrzpd+7xOl2SHoophhx6X68V3viClgBfV58KpbADyui
	zVC5eVy38uotZ6zKW1kSVE6l/nRr5Jk1a+y/QlHAXmF9AxGgb14pnDWTrjqqmpCjWTftN8gDCRapj
	Hec1IW9jQVF4NqbeUEJyGPouxVZdky2vnbaDbB22hOKjJlP8rMcxGCsZrwiEBNQkRB8W3vVjX4yYG
	aTJax+Pw==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZZYl-00000001Oqs-1Z23;
	Fri, 04 Dec 2026 20:07:24 +0000
From: Randy Dunlap <rdunlap@infradead.org>
To: patches@lists.linux.dev
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Anshuman Gupta <anshuman.gupta@intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Badal Nilawar <badal.nilawar@intel.com>,
	Uma Shankar <uma.shankar@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org
Subject: [PATCH] Docs/ABI: drm/xe/i2c: repair amc_alert_reason list
Date: Fri,  4 Dec 2026 12:07:08 -0800
Message-ID: <20261204200709.1834690-1-rdunlap@infradead.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make a proper list of the alert reasons so that they are presented
correctly instead of being merged into one line (for "Firmware
Download" thru the end of the list).

Fixes: a7203f33910e ("drm/xe/i2c: Expose AMC alert reason through sysfs")
Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
---
Cc: Anshuman Gupta <anshuman.gupta@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Badal Nilawar <badal.nilawar@intel.com>
Cc: Uma Shankar <uma.shankar@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-doc@vger.kernel.org

 Documentation/ABI/testing/sysfs-driver-intel-xe-amc |   14 +++++-----
 1 file changed, 7 insertions(+), 7 deletions(-)

--- linux-next-20261204.orig/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
+++ linux-next-20261204/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
@@ -13,12 +13,12 @@ Description:
 		Read returns a single line containing one of the following
 		alert reasons:
 
-			"none"
+			- "none"
 				No AMC alert has been received
-			"unknown"
+			- "unknown"
 				AMC alert received but with unknown reason
-			"Firmware Download"
-			"Thermal Trip"
-			"OOB Request"
-			"OOB Reset"
-			"Catastrophic"
+			- "Firmware Download"
+			- "Thermal Trip"
+			- "OOB Request"
+			- "OOB Reset"
+			- "Catastrophic"
