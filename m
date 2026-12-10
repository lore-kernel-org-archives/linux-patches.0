Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914504;
	b=SfJZuArEC2GYTzdUStw0XvfB/gJozqJEC5ktihG1skbYkBUwYf0RlR4etrK86zMyXpT1
	 3K52h6prfmN5a/B+4Uks+HbPGzmjn9CfgX+xg6tcMduwB/7SoWbSRR3l9TaHX2GwT7a3Q
	 8OK5SgX+Kert+k8Kw8I4jHHFZKs8KKDKLiLINoDmPGyEtcslw++K6GJvtLVEbIXcAVv0y
	 bSRni8Z/RFAnnacnHHLiadwtgUf51JB1UczmoRUxR1QuxtHQblS4hWDBQ1YQB9N1MMXnQ
	 I0YELcRToLgjpSsQbcxX9g0B430Ju8+Dk37OArYN/EzwTO8zW8+2kqr+lw46C2ty0EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ydtpr57pGDQij+N78dReSU1GzKYTSJ3zcuYUbBIacPE=;
	b=ZvXEZPNfsisEMt632IC3kx752jj/yHwrOJyN5PXXjOyChM8L/DktYXVgkzI+UvEmVw/D
	 iRoKdY+pF8o90rLUdb6tIi90DyNkVeQ6uAYJRJ8MhUFprDRcsU2AVFmPnQp8PIXPqF4sL
	 3fbgbL5jZKtpPuM1Rq9aA4cvVbbpcmTXpDz0HtrNXjIWBAP/Lmndo6v+GRjwPtUJ935dV
	 1oiCONNO6tckxHPEiS+fLFfrOC4VXTXlZwu63VVmlezxVFvt4AZZyYExebVol3/mF4kvw
	 y/2Or8u1I5K/6yUl0dnSC2p+V/8LiDYDbEf4Dt/onS2c1RxEDS9mK69VFivUBSO6O3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RAhodMG2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11DA606A31A;
	Thu, 10 Dec 2026 14:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RAhodMG2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B1A21F00A06;
	Thu, 10 Dec 2026 14:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914504;
	bh=Ydtpr57pGDQij+N78dReSU1GzKYTSJ3zcuYUbBIacPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RAhodMG23XKihR9a5SUMEj6WuRvqs8kUm7Kj7f6uPrOZxx6wXGtbm7JIfoGe/7HyI
	 cWvQh1rAwDzwM9wF9quUhBmEtQQSFpT1Ato8vhNTp9DxTRR1LfGt3nbXbRQs/67FAe
	 7+VhX+MGEEEuzNeuaMrVtQPIqS+79JwwiBtrwIW4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brad Fitzpatrick <bradfitz@tailscale.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 291/592] um: time-travel: dont use uninitialized fds from START ACK
Date: Thu, 10 Dec 2026 14:36:02 +0100
Message-ID: <20261210134039.824573158@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 29b27b90581fb..82ec268877844 100644
--- a/arch/um/kernel/time.c
+++ b/arch/um/kernel/time.c
@@ -129,15 +129,23 @@ static void time_travel_handle_message(struct um_timetravel_msg *msg,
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



