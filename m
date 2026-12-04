Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386643;
	b=oNSBZgNQi9fBRDBK2mlJQ+sOZEaUn7MhAktwdJoS46uD50+kyuKcDz65Q2epUzKMYqQd
	 I81EDWtLmfPvRA5zLwJ8Ejx1GBJx9otQ4z93rtaHDGiUNC5ztmVbRLvLatQP0YJejeWgY
	 hrzOnu+9IJ+DnE87t7j1XRoGYvM7dXFUVvdR536oMGCxDiriMLiK5DxKgIUjdeuZOp/B5
	 lSs3jad2GD0PuOn7iu2kqUZwsaRy55cdanyamPIcaauth1ZfiyVWdvSACSxRJlL3UPQof
	 S1oBDC2yxwazEung1nONHg5GpYMrfVfLUgDydtSQ3MYC4jLw2QVLp8Nac4x0AM2YseQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k0tYq9FZFGX/VmiJG558nQHdGRaD2rmjXx2d7Sw7TIw=;
	b=LSGlRmRCY4/k+NKbzOIgFnQcQyEuxFR7gEE8JlC6WEHuv8tgr/nJ+1ha01fEtG0MAYrQ
	 C4Fnf+B8/VsNVn3p5DEyhCbroYquKxSnN9Yf9ttM7EHUV7wxYtxmANfKkMhTtqH8nKSFw
	 cRnk9M4w7pL+DnswK0DgM6UOsIEU7L5Vu05ixadVW7QIFF/Ch9dMf+j4ZGtuvb3QTX0Hj
	 wO0ruXui5xdghV9uV3/gzgLYcU750KuTrkS0HCtuFi1rE8k6NtZULLcrUa0xClIW7Iihj
	 SaLrvTJZc0AM8/JUNaK9uIUwE+2d6B/doC4HCLOEfV2pKEjr9X8eZKCsq74JVS6+4+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xKP5Ba8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49B1F606A322;
	Fri,  4 Dec 2026 12:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xKP5Ba8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B9C11F000CE;
	Fri,  4 Dec 2026 12:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386642;
	bh=k0tYq9FZFGX/VmiJG558nQHdGRaD2rmjXx2d7Sw7TIw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xKP5Ba8BnwS1VBxVVHuSXJOgHuVyxF7IMRxA8Lnr8UQJmB0FbO/sSprBLIzsHcbQN
	 Ub9Gf+exx3C+olPpqHgllWigCCPo9G1J2xG8QyNcVzoBHDf3VnpZXy8T81Kvtxv2J9
	 rj1qcj3VRy/GWlTvQWHoazyXUIA4fL/5QOwkcR2E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivan Verbovoy <ivanverbovoy@gmail.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 1051/1167] Input: da7280 - do not advertise FF_GAIN
Date: Fri,  4 Dec 2026 19:07:58 +0900
Message-ID: <20261204100729.571481034@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ivan Verbovoy <ivanverbovoy@gmail.com>

commit c1f4db7e869ce7dafd1811a75b392740985e1199 upstream.

The driver sets FF_GAIN in the device's force feedback capabilities but
provides no set_gain() callback. input_ff_event() checks the capability
bit, not the callback, before calling ff->set_gain(), so an EV_FF/FF_GAIN
event written to the event node by any process with write access to it
calls through a NULL pointer.

The driver has no global gain to set: a constant effect carries its own
level, and a periodic effect plays a pattern from the device's waveform
memory. Drop FF_GAIN from the capabilities, so that input_ff_event()
ignores such an event.

Fixes: cd3f609823a5 ("Input: new da7280 haptic driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ivan Verbovoy <ivanverbovoy@gmail.com>
Link: https://patch.msgid.link/20261109-da7280-fixes-v1-1-09cc3650261c@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/misc/da7280.c |    1 -
 1 file changed, 1 deletion(-)

--- a/drivers/input/misc/da7280.c
+++ b/drivers/input/misc/da7280.c
@@ -1228,7 +1228,6 @@ static int da7280_probe(struct i2c_clien
 	input_set_capability(haptics->input_dev, EV_FF, FF_PERIODIC);
 	input_set_capability(haptics->input_dev, EV_FF, FF_CUSTOM);
 	input_set_capability(haptics->input_dev, EV_FF, FF_CONSTANT);
-	input_set_capability(haptics->input_dev, EV_FF, FF_GAIN);
 
 	error = input_ff_create(haptics->input_dev,
 				DA7280_FF_EFFECT_COUNT_MAX);


