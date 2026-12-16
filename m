Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435421;
	b=VTyh81AZ6172kI/Kg75K4yksL1yG4bBsnIujrunVN1hkWCS8irSFd7QXof++WfOUjK6Q
	 ockPeuqVm94O+9s20DQqNuuOo93gx/1zripzkQLoDi2+cbkmrHQMyaKMrXcHIM7N/DZtK
	 NkUglIx4HvWZxQCT/sN0h+uJSO1N3fxYrYyMBuHB1w6W3sY27UsoOm3CsFL0uJl0e6YRs
	 ik7UBzi/6HU3LQ9CUHY52eM8/retMiJVzTbatf78uGrBF0Ev/5tqosxv7ofEl3sXUasQu
	 TbEX98bsBaPK8Ab5w9h9Y4Zdu2dGq1pv716qXCabocxa1tn/CbXpVnxUDovzeW48ArQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qNFWB78IgvsGCL8JLVxYLCzQjxBO5pirrZnyFNecj9Q=;
	b=m+47kpQVAlsxXQESij5jj5StNX4mxlCaJPUI4esXYfVtV9G0rRB0w1G2Qu7nytn7jEHL
	 0zj2he1U2HgL3s4cP3LQmgF1ZcfDl5vfgQNZU71LSqzegIQQidyPuNG9Ini603VvOKufj
	 3yXra0FVCuWOsOZAJUh2WSRTWUPqIQJL2hHw39lhKjIuypT34C5bwIW9iHjJP/sMGG9TU
	 3sUsK844Jy8LFsCnK6Rm9hLSByi02rGGQbFrwtcxCRnEm9UoxmdfrNyRTa2YvCEAk1wS0
	 glnpncD3yP3DKm9595TmTvpKzxcEfwcsj7Jtc8vuATRL01MrZN8uxXvVhATlfng8/Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ohrNDOue;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF9D606A32C;
	Wed, 16 Dec 2026 15:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ohrNDOue
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D2A61F01566;
	Wed, 16 Dec 2026 15:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435420;
	bh=qNFWB78IgvsGCL8JLVxYLCzQjxBO5pirrZnyFNecj9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ohrNDOueMpa6X6wieN64kzQKDwNuWYOLocGzz/0bNf7Z4z4oRajjavMdi6Trqnwiz
	 +5885H+FituAY95kg/3JuNl08ssxb4CVInMYWgqU6cLrHAb1CSK16Cu6jE7WTWlFHa
	 o5rdHUphauKdf17KP04n8016GMQI0RCQ4W6wImjw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Shekhar Chauhan <shekhar.chauhan@intel.com>,
	Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH 7.3 0693/1124] drm/xe/oa: Ignore a HW tail pointer outside the OA buffer
Date: Wed, 16 Dec 2026 15:47:14 +0100
Message-ID: <20261216145400.114938106@linuxfoundation.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

commit 9b0cdb88f0fc82a4ea1da2793b45b7001f6e2233 upstream.

A device that stopped responding, e.g. during PCI error recovery or
after a surprise removal, returns all ones for the OA tail pointer, and
a reset device returns 0. Subtracting the GGTT address of the OA buffer
then leaves a tail offset way past the end of the OA buffer.

Since xe_oa_circ_diff() replaced the masked OA_TAKEN(), nothing brings
such an offset back into the OA buffer. xe_oa_buffer_check_unlocked()
walks backward from it, reading report ids and timestamps out of bounds
of the OA buffer mapping, from the poll hrtimer in hardirq context and
with the OA buffer lock held.

Ignore a HW tail outside the OA buffer, as if no new reports landed.

Fixes: cffd77865f47 ("drm/xe/oa: Enable Xe2+ overrun mode")
Cc: stable@vger.kernel.org
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>
Link: https://patch.msgid.link/20261124201150.405479-10-umesh.nerlige.ramappa@intel.com
(cherry picked from commit 47dc94bf41179e3115aea7b363635e87680b7cd2)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/xe/xe_oa.c |    9 +++++++++
 1 file changed, 9 insertions(+)

--- a/drivers/gpu/drm/xe/xe_oa.c
+++ b/drivers/gpu/drm/xe/xe_oa.c
@@ -271,6 +271,15 @@ static bool xe_oa_buffer_check_unlocked(
 	hw_tail -= gtt_offset;
 
 	/*
+	 * A device that stopped responding, or was reset, returns a tail outside the OA
+	 * buffer. Don't walk the buffer from there.
+	 */
+	if (hw_tail >= stream->oa_buffer.circ_size) {
+		spin_unlock_irqrestore(&stream->oa_buffer.ptr_lock, flags);
+		return false;
+	}
+
+	/*
 	 * The tail pointer increases in 64 byte (cacheline size), not in report_size
 	 * increments. Also report size may not be a power of 2. Compute potential
 	 * partially landed report in OA buffer.


