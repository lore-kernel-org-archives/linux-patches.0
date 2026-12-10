Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912373;
	b=ZA3ggDMGQ+r9pp9RQbCoj1F56Zv8t6YeOoGAYh7DQQlwN8Gn4acPd5KLo9Xz3BAncClR
	 M3tY0mJ/a/soPWn9ADmfTngS2mPQ06f7Vdyq5Y4TiY8T2ngiVtWSCkbFxuTIh7WORCRFi
	 Vuz2LFfEVYzxmTJqeixxzNaYGgliC6o/VWa91Vx7TU0Wn7goThQqJRCEOCbw/oyqQYJmo
	 oUtJzZduhxaH3WV6uSpyAs3WVKuxTrNFn9jgdBy7uTfptwBhtxV6oFoSpIWTX9YNyJLMw
	 FwPfT5DvBLDqO6QhLU+ltMAAQhAFE9VjxaIKlydAFlOKrFJU7zvJola1o+D6CVuh34g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Upmt8TfRbZgQYgychzR46y2hejyVfbddNMf2AfHWus=;
	b=q2v0DVkbrAjjYKeSuqlBWsHF765yi83CAK80rHEnId+0iMEojUOjaw4Uruw5nI6uw68l
	 GDPYudfablACzbPubv8/0NKCMmr6MAL0tl1ZDsmn1Vr1lGU8Gz8EYif8tYBLx/91QFD5V
	 ys4OCMIYeEdhbjxooBBQBndELd1AO20XfLfQORdOJhpTusoMFqwJgCeW04q05cYV9FQHA
	 ZyKF6kyYD9tg+b9oHlKZH2BipAi8RHM9/RLjBA1QDVk+rcbxaUCWjS57JnsJ8Fe0olPHz
	 Xl9Qt0upaonnwNotaQb84Z0HB2p82cz7q6mQRLeOg1eGlvAmAkbMas+GOz+uTJ4koEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uH8dtcHp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B1E606A31A;
	Thu, 10 Dec 2026 14:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uH8dtcHp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A70981F00A04;
	Thu, 10 Dec 2026 14:19:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912373;
	bh=1Upmt8TfRbZgQYgychzR46y2hejyVfbddNMf2AfHWus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uH8dtcHpZ5Gw38fzXL98koNdSvfwlfrJEzg4C2EGiZu/GYnwgbFB4LA0dRQiEyvRT
	 SUPdf8uuUVVsHw6ufSYHhYws5k2sSAcaomZVjXPzablKsi14GxmGwvyze/afcIjkYD
	 rBMNDF7N4Yg55fo8nRU06US+dwQVV5O4z/3YSGYA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brad Fitzpatrick <bradfitz@tailscale.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 291/588] um: time-travel: dont use uninitialized fds from START ACK
Date: Thu, 10 Dec 2026 14:36:03 +0100
Message-ID: <20261210134039.536794344@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Brad Fitzpatrick <bradfitz@tailscale.com>

[ Upstream commit 5223181839096ad60d55b98d98497e939247bd0c ]

When the kernel connects to an external time-travel controller, it
expects the ACK of its UM_TIMETRAVEL_START message to carry two file
descriptors: the shared memory area and a log file. It reads them with
os_rcv_fd_msg() into an uninitialized on-stack array, and then uses
both array elements whenever the message itself was received in full.

os_rcv_fd_msg() leaves the array untouched if the message came without
an SCM_RIGHTS control message. That is what any controller that does
not implement the shared memory extension sends, which the protocol
allows: such controllers are why the kernel falls back to message
based scheduling. In that case the kernel passes stack garbage to
mmap() and then close()s both values.

With CONFIG_INIT_STACK_ALL_ZERO, the default where the compiler
supports it, the garbage is 0, so the kernel closes its own stdin. The
next file descriptor it opens, the epoll instance used for IRQs, then
becomes fd 0:

  $ ls -l /proc/$(pidof linux)/fd
  0 -> anon_inode:[eventpoll]
  1 -> /tmp/uml.log
  2 -> /tmp/uml.log
  3 -> /dev/shm/#200843
  4 -> socket:[216518625]

Without stack initialization the kernel may instead close, or map as
the scheduling area, any file descriptor at all.

Initialize the array to -1 and only use the descriptors that were
actually received. With the fix, fd 0 stays what it was and the epoll
instance gets the next free number.

Fixes: bfb80d8bc92f ("um: add shared memory optimisation for time-travel=ext")
Signed-off-by: Brad Fitzpatrick <bradfitz@tailscale.com>
Link: https://patch.msgid.link/20261116-bradfitz-um-tt-start-ack-fds-v1-1-c98901dfba85@tailscale.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/um/kernel/time.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/um/kernel/time.c b/arch/um/kernel/time.c
index 17da0a870650a..29ff26a3cd73d 100644
--- a/arch/um/kernel/time.c
+++ b/arch/um/kernel/time.c
@@ -140,15 +140,23 @@ static void time_travel_handle_message(struct um_timetravel_msg *msg,
 	}
 
 	if (unlikely(mode == TTMH_READ_START_ACK)) {
-		int fd[UM_TIMETRAVEL_SHARED_MAX_FDS];
+		int fd[UM_TIMETRAVEL_SHARED_MAX_FDS] = {
+			[0 ... UM_TIMETRAVEL_SHARED_MAX_FDS - 1] = -1,
+		};
 
 		ret = os_rcv_fd_msg(time_travel_ext_fd, fd,
 				    ARRAY_SIZE(fd), msg, sizeof(*msg));
 		if (ret == sizeof(*msg)) {
-			time_travel_setup_shm(fd[UM_TIMETRAVEL_SHARED_MEMFD],
-					      msg->time & UM_TIMETRAVEL_START_ACK_ID);
+			/*
+			 * A controller without shared memory support
+			 * sends no file descriptors with its ACK.
+			 */
+			if (fd[UM_TIMETRAVEL_SHARED_MEMFD] >= 0)
+				time_travel_setup_shm(fd[UM_TIMETRAVEL_SHARED_MEMFD],
+						      msg->time & UM_TIMETRAVEL_START_ACK_ID);
 			/* we don't use the logging for now */
-			os_close_file(fd[UM_TIMETRAVEL_SHARED_LOGFD]);
+			if (fd[UM_TIMETRAVEL_SHARED_LOGFD] >= 0)
+				os_close_file(fd[UM_TIMETRAVEL_SHARED_LOGFD]);
 		}
 	} else {
 		ret = os_read_file(time_travel_ext_fd, msg, sizeof(*msg));
-- 
2.53.0



