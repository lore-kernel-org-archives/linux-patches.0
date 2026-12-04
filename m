Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380230;
	b=uDpsjeRK++xj0zM4uZtBVTjJvI7Xm1zwsSUNb9wXSKpbdm93tVQBE+0UG9kFTeQUPfOv
	 QX8p5UQABnHDaJ7aUajawBTaG/56h92lanEBnIkPocgtSfC17ojdDZwcBE+BZ1DnCxvcm
	 oez2hxePL++2/yHOMlfKwr4YcqWfABwiPcNjLRw0Zb+oIZJXV8JrZ3Hqk8uL/Cq+HU70s
	 OkZK7KKPyuvnPcWlGZrg0VvqXNfF+DkRP7qtdvD1LN1xiCSaaCdlHbIqNTGp4s6Bdxtyn
	 nyUpIB2Id3b3FCcwcda4dPrEqv5XpColPlUTpJCqkFLZ9S8FrsTn2SREB9d4GGaOyRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380230;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iRkzZT3fiiNe3L4R+PfeyFfZrFqqUcPmG3y7Vx+qGg4=;
	b=UEHLiLkEOBDeq0a8Ql3XdKwxav8OzFon4KdS0ejUPnIKq/d3jWPPt0tEW1VGNS6FTvYo
	 m9/G5KwZuOQuBxIgROb0RgkQD/r7yWKmuNF4Cq3DGWpinPIm1bPUIOjWJVS8ReIVrAGL1
	 7ggVEBpd0eELgd3GDRORU9+hc1UYewciid/LgyqBlvbM59GZQBY2aEiJyBoKbX3jP5FQj
	 M1dkTcXPxvaDjci9ye7OUPtShLa65/HO8syEqrMjkB1DgTUEBh6kF0VPblIA5ZkTtDXAQ
	 K/+VujuXbCP6IhQ+kByBY7e0o50ocx5bpIBr48y8UR6NDK51PFTjCtI8cno173QHO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ciO7IvNp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206E8606A322;
	Fri,  4 Dec 2026 10:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ciO7IvNp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FA481F000C2;
	Fri,  4 Dec 2026 10:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380230;
	bh=iRkzZT3fiiNe3L4R+PfeyFfZrFqqUcPmG3y7Vx+qGg4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ciO7IvNpXw7W3eJ0P4HT/t3yZSH27hrKiwM6zDSKo0dssqDED3TjhYG+ronZKNT3G
	 IJ4r7W6s9lN10y46L1ayRYezNc5ems+79wcNDa/j2iLIMavYYhVeq8WgGsJ1ENRdwA
	 TS2e+ZgoqMNxo3z5wIaG/fzS5oEG4sDhvIdk97Rw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Semyon Maryasin <simeon@maryasin.name>,
	Joshua Crofts <crofts@kernel.org>,
	Zhang Lixu <lixu.zhang@intel.com>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 132/742] HID: sensor: custom: Set owner for misc device
Date: Fri,  4 Dec 2026 18:59:56 +0900
Message-ID: <20261204100638.638317472@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

[ Upstream commit 452a24b2c2ed95aa246fcb3fcaf74a97a95c02a4 ]

Set .owner in the misc-device file operations so open file descriptors
keep the module loaded until their release callbacks have completed.

Fixes: 4a7de0519df5 ("HID: sensor: Custom and Generic sensor support")
Reported-by: Semyon Maryasin <simeon@maryasin.name>
Closes: https://lore.kernel.org/all/CAM2dg7ewfVJSP4rFyhkCB1Rmd1+X56sAg=eUdbPthG2xrLqwQQ@mail.gmail.com/
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Tested-by: Semyon Maryasin <simeon@maryasin.name>
Tested-by: Zhang Lixu <lixu.zhang@intel.com>
Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/hid-sensor-custom.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/hid-sensor-custom.c b/drivers/hid/hid-sensor-custom.c
index c2b425afd951b..72e5639cb1d9a 100644
--- a/drivers/hid/hid-sensor-custom.c
+++ b/drivers/hid/hid-sensor-custom.c
@@ -719,6 +719,7 @@ static __poll_t hid_sensor_custom_poll(struct file *file,
 }
 
 static const struct file_operations hid_sensor_custom_fops = {
+	.owner = THIS_MODULE,
 	.open =  hid_sensor_custom_open,
 	.read =  hid_sensor_custom_read,
 	.release = hid_sensor_custom_release,
-- 
2.53.0



