Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439537;
	b=tf+qVvXm57Krojwi9eo1WF4vdR8z7K01X2Fb5lUh/ZV+PKtBTBoPz3sE/TWMuw8iBdrX
	 SNIgkMgNTrmRWQG8hD+xP9z5GEAB43A7eDEqVS9RRKuc1ywuRtav0MTdFUWSmTd0T/aJ3
	 OQk8swqdI9RmQR+7WaA83lb/V2lMj1ZeveHdjGY/7nonszN/wIluQ1I7fJM4zft97K8yT
	 L2AiSfY7PEhd3BlshOOWheuViT/5FE/HUG5QHprh894fvmGUmim02Unz2LhAVw/M834uW
	 WbbU31VbBSOOETo+8arywB7Q9dpce0JGNgLnZP/Q31RYT/3rqEVEYS2YV9M/TP8SAbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439537;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7hJFmWKX6ojyFuXdYBJPfYliNb27jCjvI7W0AgQrpB4=;
	b=x3ak7uz5zvxIbluAmeWl6U52OXc070nqkSSb2ZwYaouzBfYiqluGZUhyYriHZPe7ZpCH
	 fn6kCY/d3fUg3HoAHPIv8l8IapZ/876z8fO+NZoYdbFXbtzsIbsCzdd91gw/9DxP56FR/
	 LwoMHQ/zJN5WmhY68m+ISPgbqSAxoukBu7xlIGrdzaCsBAPZdqxzJr/7+HQa+OeB3u2ay
	 lHIJ+O2rOH1sguzb663ijbJTub7IdTgkDhJE9t8WpBI72mgSjC/AhpVn2eJoTD1ofTRaU
	 bKAdmQOZuyMMSj2yBd04l5JXI7W66jYgpD+s3vwlCrReLZvmpBRzsExZEMWa4TTcB4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lR0MXHMm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6BB606A321;
	Wed, 16 Dec 2026 16:45:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lR0MXHMm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFA161F00936;
	Wed, 16 Dec 2026 16:45:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439537;
	bh=7hJFmWKX6ojyFuXdYBJPfYliNb27jCjvI7W0AgQrpB4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lR0MXHMmDwM6klNE1XW+Lrvu78VBDH+vH0uNYVsVy0+smECEqmhWC6TWLb5Up4pdi
	 8TdQZ4OMjgH5R+cr5vTsa42z4g7Z2MLeBC2U/T7yjUhc87qNQrXVZvBtnb6O809dat
	 GU1Yzti1y57W1FKtFvcwnmsZVOHyz27JXdgWZyJ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lee Jones <lee@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.18 733/986] Input: applespi - disable touchpad registration work on removal
Date: Wed, 16 Dec 2026 15:49:52 +0100
Message-ID: <20261216145346.489119269@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit 22b19cf2f74af7e7135d2421b85c63b69bca3d3b upstream.

applespi_probe() allocates its driver state with devm_kzalloc_obj() and
initiates an asynchronous touchpad information query whose completion
schedules applespi->work to allocate and register the managed touchpad
input device in applespi_worker().

applespi_remove() disables the ACPI GPE and drains in-flight SPI writes
and reads, but never disables applespi->work.  If a touchpad info
response scheduled applespi->work just before applespi_drain_reads()
completed, applespi_worker() can run during or after devres teardown,
corrupting the device resource list via devm_input_allocate_device() and
dereferencing freed driver data.

Disable applespi->work synchronously after applespi_drain_reads(), once
no further SPI responses can schedule it.

Fixes: 038b1a05eae6 ("Input: add Apple SPI keyboard and trackpad driver")
Closes: https://sashiko.dev/#/bug/linux-bb2fd773-6c20-468c-a092-6814f008077f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261127145209.2884170-3-lee@kernel.org
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/keyboard/applespi.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/input/keyboard/applespi.c
+++ b/drivers/input/keyboard/applespi.c
@@ -1821,6 +1821,7 @@ static void applespi_remove(struct spi_d
 	device_wakeup_disable(&spi->dev);
 
 	applespi_drain_reads(applespi);
+	disable_work_sync(&applespi->work);
 
 	debugfs_remove_recursive(applespi->debugfs_root);
 }


