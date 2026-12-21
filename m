Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868871;
	b=dl0E+6FNTlB9Zz5kSXMFGEjUTbG1/wHlxNN4JHI8XL22jDeTHNEzutKMTywAZBIUo/Qa
	 fTWyKUhVlO3C3c2FJKu/Mym+rXPGisry3cMShz9wFkH7iylFua0ILeHTibF37bz2RE63c
	 JIB4Zb3NeWv26CWRz9g20YGho88rW8HmjOik3kIShNJzmUC/HkrdtyTTv3Ja3X0lRFIGo
	 IuBqsJIiMIVSoD3HgaNySuVJD0tXJgFuOn+iFzv08I+m2Y8Q7sQtJOSHS0Bz7uLkhh9Gt
	 liCVntS3b5EazlWH5l1KBWXQef6AJnsUeF0FZoDm12J5f3PR28Va19LafsKHIKXHGeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868871;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0OGRgmu8X9xByKZc28yBUdNmB+g1na6oUsLJAmBxhGQ=;
	b=5Xojd7EyVRlh4DdTKmuJhEE586W7UUBKMITSHluhfshtgL0DcZ9eTERcCLrO9uNLg5P9
	 0X2J+iYDTtKwiX+8xcYIZiluEfwMRdrNXZdymo5aLVC60wlIZ1ib36eEs3HAF+TLhiv0z
	 dgpPWHJLml5lFw0sPNkDeYk7BQxUG3hCLz5ltxdamEc0zn+FKQsJL8iQ3hXC6XlQR3Kka
	 n16G706ZxDBqTboNMPNOaof/I9evUjPHBil46rQLPn6FU/rTeNnWCQkmnaP3sEiwswSNB
	 PqOU3rmoxTPrJgiWKiBTQbg7IPtEolVFXRRlsZz6w1s2o+ciQx0detBW6/QpiL8rxVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2HdFJIfx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65969606A31A;
	Mon, 21 Dec 2026 16:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2HdFJIfx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C88BA1F000D9;
	Mon, 21 Dec 2026 16:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868871;
	bh=0OGRgmu8X9xByKZc28yBUdNmB+g1na6oUsLJAmBxhGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2HdFJIfx17DF5xjsFRLWPrqk6kHUvi2rB8yC8AIemHoVk8enYnM3YETpnQV2mh96s
	 W7sanUu68+FHFF9ejlFgCE7Ole1tZgupf9rfrG/G/t0YYCViJJRKl0W9N/dNVMq/eh
	 HA3Kq+4T47ET7uSwQbuBe8/4pVg2pnp1bZGAJUko=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	Prike Liang <Prike.Liang@amd.com>
Subject: [PATCH 7.3 168/359] drm/vblank: Stop drm_crtc_wait_one_vblank() when vblank is turned off
Date: Mon, 21 Dec 2026 16:51:08 +0100
Message-ID: <20261221155109.976647324@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Prike Liang <Prike.Liang@amd.com>

commit ae39eae1ee001c33057fd07bd3b6cea232073f31 upstream.

drm_crtc_vblank_off() turns off the vblank interrupt even while someone
holds a vblank reference and waits for a vblank. It then wakes up the
vblank wait queue. DRM_IOCTL_WAIT_VBLANK stops waiting at this point,
because its wait condition also checks whether vblank is still enabled.

drm_crtc_wait_one_vblank() only checks whether the vblank count has
changed. Once vblank is off, the count doesn't change, so the woken
waiter sleeps again until the wait times out after one second and warns
"vblank wait timed out". This happens, for example, when the fbdev
damage worker or FBIO_WAITFORVSYNC waits for a vblank while the driver
turns the CRTC off for suspend or a GPU reset.

Make drm_crtc_wait_one_vblank() also stop waiting when vblank is turned
off, and return -EINVAL if no vblank passed, the same error that
drm_vblank_get() returns when vblank is off. The wait condition is
checked before going to sleep, so this also covers vblank being turned
off between drm_vblank_get() and the wait. Waits that see a vblank or
time out behave as before.

The two cases differ in that drm_crtc_wait_one_vblank() warns "vblank
not available" if drm_vblank_get() fails, but doesn't warn if
drm_crtc_vblank_off() ends the wait. That is intentional: it's a
failure to call the function while vblank is off, but a waiter, such as
the fbdev damage worker, can't keep the CRTC from being turned off
meanwhile. The error only tells the caller that no more vblanks are
coming.

Link: https://lore.kernel.org/r/20261119082424.554841-1-Prike.Liang@amd.com
Fixes: e8450f51a4b3 ("drm/irq: Implement a generic vblank_wait function")
Cc: Thomas Zimmermann <tzimmermann@suse.de>
Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Assisted-by: Copilot:claude-opus-5.5
Signed-off-by: Prike Liang <Prike.Liang@amd.com>
Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
(cherry picked from commit e858ef4ccce94bc1a766efe7a5f7c352e2a0fd9a)
Cc: stable@vger.kernel.org # v7.3
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/drm_vblank.c |   16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/drm_vblank.c
+++ b/drivers/gpu/drm/drm_vblank.c
@@ -1303,7 +1303,9 @@ EXPORT_SYMBOL(drm_crtc_vblank_put);
  *
  * This waits for one vblank to pass on @crtc, using the irq driver interfaces.
  * It is a failure to call this when the vblank irq for @crtc is disabled, e.g.
- * due to lack of driver support or because the crtc is off.
+ * due to lack of driver support or because the crtc is off. The wait terminates
+ * early with an error if drm_crtc_vblank_off() disables the vblank irq before
+ * a vblank passes.
  *
  * Returns: 0 on success, negative error on failures.
  */
@@ -1323,14 +1325,22 @@ int drm_crtc_wait_one_vblank(struct drm_
 	last = drm_vblank_count(dev, pipe);
 
 	ret = wait_event_timeout(vblank->queue,
-				 last != drm_vblank_count(dev, pipe),
+				 last != drm_vblank_count(dev, pipe) ||
+				 !READ_ONCE(vblank->enabled),
 				 msecs_to_jiffies(1000));
 
 	drm_WARN(dev, ret == 0, "vblank wait timed out on crtc %i\n", pipe);
 
+	if (!ret)
+		ret = -ETIMEDOUT;
+	else if (last == drm_vblank_count(dev, pipe))
+		ret = -EINVAL; /* drm_crtc_vblank_off() ended the wait */
+	else
+		ret = 0;
+
 	drm_vblank_put(dev, pipe);
 
-	return ret ? 0 : -ETIMEDOUT;
+	return ret;
 }
 EXPORT_SYMBOL(drm_crtc_wait_one_vblank);
 


