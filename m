Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910611;
	b=L4OxT+i8iSZ7jnLoEfg7WChPuKJ1529ElyoAXHJ4eYt91nkwH6jF4v0/kNLIoAqvAkA0
	 joMPMbjwNMY383j1G/LBZawkMqRrRgSv2+V+6fIqqr+Mykt1mjQnmg6zQuId8Qvfcpko3
	 8EmyFsg9JkO2THJEmLRB4nuPjSkgeZV7FWaWeTYOxw5zxh+4jD6FZg2M9Prg8XzHhN+T2
	 FIoEC6647A7vlaLOE3twypzIw8SvP6xzuuZGihWITuPGFbiRsScI/YBwhRymWSZ3Q71sP
	 f7J5BW/KJCb9+HEK7o2ScCFfLKmKtDTCljcvvBhr5tA2Jcm4auy8FDNZea6Kee2Zgqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cy2cojmvlkMMD3kheYgOEeuXgVG3mhEi3MLxlMJc/ac=;
	b=O3A12gMnUch+GV0zKGXkd1dEwjggWEtp745WpkzHHkTqD/F8QGHfW0UNDpVLNFcRTT/J
	 uCwDfYK/hjHEt1Z+1WjRD6B47pAIXXVTCJeiagO0TWuo4fsbohEFcn9ZOPuGFAMC1XWVo
	 DsgD5Z2NM0KvlgrBKbNrcvuCSpLl18sXGqulLiIY1QeKV3i4ypN3kao8wDF+RsNKYPp4+
	 Iw3d5Xlcwf/SFQq9prS+xWHYdPmyJxsWeEn/9kdamEE9uIxHBW69vbfSSLVKCOrRS3lUN
	 wtkzxEsJ3ixAZ92NCTO/gRy8hN3JvXIqvO/jAGTurQYL8z/2mJpTrGeVWSk3EZbvDvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GyM8Ne0j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB39606A331;
	Thu, 10 Dec 2026 13:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GyM8Ne0j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0121F0092B;
	Thu, 10 Dec 2026 13:50:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910611;
	bh=cy2cojmvlkMMD3kheYgOEeuXgVG3mhEi3MLxlMJc/ac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GyM8Ne0jqGrtedRLpXUH3Z7P4u7YN0xOQo4q+s4DAG/rS91Iusod/2Yw4zYldL+8l
	 LqVLd7/j6rr7XvFIuayKkQbZ68uY+qTehslQi+m4BwrNYKkctXJmAGbpqkKAD+K4Dx
	 pUGUEDJ5ny8hY5JZA3RCFBhWOGXcYx+gFPp1YnZ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Armin Wolf <W_Armin@gmx.de>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 157/509] platform/wmi: Allow wmi module to load when acpi_disabled is set
Date: Thu, 10 Dec 2026 14:35:04 +0100
Message-ID: <20261210134027.525668879@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Hans de Goede <johannes.goede@oss.qualcomm.com>

[ Upstream commit 8ab84b8e07ce3988c4fafbb9c622ec9e12e3b065 ]

The core wmi module provides symbols which may be used by other modules.
These other modules may still function when acpi_disabled is set, but
the current behavior of acpi_wmi_init() returning -ENODEV when it is set
causes loading these modules to fail because the wmi module these depend
on fails to load with -ENODEV.

One example of this is booting a kernel with both DT and ACPI/WMI support
on an arm64 systems with devicetree which will lead to acpi_disabled being
set. Trying to load the amdgpu module will fail in this case because it
uses symbols from the drivers/acpi/video module which in turn uses symbols
from the wmi module. Note the video module itself already contains handling
to still load when acpi_disables is set for similar reasons.

Fix this by allowing the wmi module to still load and also register
the class and bus instances since some exported functions like
wmi_driver_register() rely on these being valid.

Fixes: e2c1b56f3dfa ("platform/x86: wmi: Move WMI core code into a separate directory")
Reviewed-by: Armin Wolf <W_Armin@gmx.de>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Link: https://patch.msgid.link/20261112134905.6100-1-johannes.goede@oss.qualcomm.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/platform/wmi/core.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/platform/wmi/core.c b/drivers/platform/wmi/core.c
index 529825dcfbfea..412f2e23b01d1 100644
--- a/drivers/platform/wmi/core.c
+++ b/drivers/platform/wmi/core.c
@@ -1573,9 +1573,6 @@ static int __init acpi_wmi_init(void)
 {
 	int error;
 
-	if (acpi_disabled)
-		return -ENODEV;
-
 	error = class_register(&wmi_bus_class);
 	if (error)
 		return error;
@@ -1584,6 +1581,9 @@ static int __init acpi_wmi_init(void)
 	if (error)
 		goto err_unreg_class;
 
+	if (acpi_disabled)
+		return 0;
+
 	error = platform_driver_register(&acpi_wmi_driver);
 	if (error) {
 		pr_err("Error loading mapper\n");
@@ -1603,7 +1603,8 @@ static int __init acpi_wmi_init(void)
 
 static void __exit acpi_wmi_exit(void)
 {
-	platform_driver_unregister(&acpi_wmi_driver);
+	if (!acpi_disabled)
+		platform_driver_unregister(&acpi_wmi_driver);
 	bus_unregister(&wmi_bus_type);
 	class_unregister(&wmi_bus_class);
 }
-- 
2.53.0



