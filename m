Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435873;
	b=hDVeJB/B5c5AH9Emv5xGu+sWHsxd1gr7w3mTf1CMkyC4UZ2CAC3LvfA/3yEdgr8C5EHV
	 ewNPo5XAENksym3b/HfZqO8Bdpi717+gNzY7mEkTKcfpk+sd5FogSLsqaWAgemenKuQ1c
	 7mM89ScVNZcB72sNyP3RCAXOej9UgmBzWd+qaxScA9UedzIUOB4CxM1EYDyjngkG364OH
	 TIKN6FCh4fOMHC/N0oYbTofQcvD11Xjfi3p0EHNFG7eziuk6L/X18hKsHZqh2fJBriFp1
	 TTFQhG4kB+0hGJxE3uPz5beBLqX22uZ5RC7ArhrWamIsoWMGqNtK2zOs/OL3Qa29PhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/854sq6HpG8LwQ1E0JHSmEPccaY3jc3HCm4gLUPySUo=;
	b=hW8WdrIg4mGnHrVl2bHsBVAPWV5Op4CQwnqAbN4s4XQKBHeqtiLEXK4OzFyNy6hZYPvD
	 zQbY4AqElZQUYqQL/uZTezsyMr5j6Jf2hy4p4wOA+ScjIys0BpMPduIaekRQ2TYRvXQZg
	 m8peHTInjF7ORdAyX/RB2zHF5JvoSr0HB7DNDYSex74Em+gDA99mBza2tE+S7toPyi/AQ
	 Axreix6/TtJSPB65eEzyS/wOIxsfm857Ne2ClfVXiYVYEsyo8b+pksivrXrl3rngU2Yyy
	 hhlf1L6mH4tUXYJr/IajtAmZn1q3kWvEgri9VTbs5McRb45L6Y1UQAYkWtn+XQbPpvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IPwk37Ex;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F4DA606A31D;
	Wed, 16 Dec 2026 15:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IPwk37Ex
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B481A1F01562;
	Wed, 16 Dec 2026 15:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435873;
	bh=/854sq6HpG8LwQ1E0JHSmEPccaY3jc3HCm4gLUPySUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IPwk37ExcQb8lKPsQ7cygpjbkffIEUaJHCZXflgNHi+G4Q/z6y3S+59Hxy0lDaeY3
	 Lcu5k69r+4ZIjY0FTzHDpjBb55jg4w14CQkfNGDRlJzQ0Vd86cNPFnmka8g8bw3cwW
	 +IhfUoEThFX4p+2r2009BYMYHDXdXH8/Pl26pr+o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ziheng Wei <zihengw03@163.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: [PATCH 7.3 0853/1124] firewire: core: defer old_rom assignment until kmemdup() succeeds
Date: Wed, 16 Dec 2026 15:49:54 +0100
Message-ID: <20261216145404.204514454@linuxfoundation.org>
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

From: Ziheng Wei <zihengw03@163.com>

commit f87aec12a42b7c8bcfbb931b71d19f5786ee1fe5 upstream.

In read_config_rom(), old_rom is declared with __free(kfree) and assigned
device->config_rom before calling kmemdup(). If kmemdup() fails and returns
-ENOMEM during fw_device_refresh(), the cleanup handler frees old_rom while
device->config_rom still points to the freed buffer. Subsequent config ROM
reads (via sysfs or refresh retry) then hit a use-after-free, and
fw_device_release() double-frees device->config_rom.

Defer the assignment of old_rom until after kmemdup() succeeds, inside the
fw_device_rwsem write lock where device->config_rom is replaced.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: b330f98ff238 ("firewire: core: use cleanup function to release cached configuration ROM")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
Link: https://patch.msgid.link/20261202110250.1641372-1-zihengw03@163.com
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firewire/core-device.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/firewire/core-device.c
+++ b/drivers/firewire/core-device.c
@@ -797,12 +797,12 @@ static int read_config_rom(struct fw_dev
 
 	device->max_speed = speed;
 
-	old_rom = device->config_rom;
 	new_rom = kmemdup(rom, length * 4, GFP_KERNEL);
 	if (new_rom == NULL)
 		return -ENOMEM;
 
 	scoped_guard(rwsem_write, &fw_device_rwsem) {
+		old_rom = device->config_rom;
 		device->config_rom = new_rom;
 		device->config_rom_length = length;
 	}


