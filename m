Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911071;
	b=YVrePHvJXl+PUIo2PzsRpVhFhYccIGoGjGJXP28/w4I9NfqUx3JmP33LPgvtqE1M1hE4
	 YyguMK/sOx7otWSbOPmRPTBD6lze9Tv82n4nDDBtgjBJiMCRvowOInAedC9yGsFRiTMui
	 WujcaQP53la99qqd8JXZmMeadGAqsDodUaOziZa2pk3yoyb266RJIw26zx9sneHi0acBd
	 pijR641G+9WBZJZlKIERjdbm8pKbqIvkWDebES+6ZVEttzPnybHZU6MtCPbGi7zMplN50
	 4cpnPBQU75JRGA4GzUPb3temGNjRrucYa+ssLjiHXvS04uHj6APrNGU8AxkS84mVf3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hQK6Szfch+voLxB0Fl9LwwWJfwRa2K2YAepaMRxE2Yw=;
	b=Amk3P86FkiyqcBaFj15O3M/QEj58p7QwRwQo34iAqQ0VITqNTko4BvclxifLCoX/3mee
	 Bzg0Z2CyKUZ7WoxYDYjwfrBTwmbpslUjU7uZK1p1D0Q9L9A2xVcqwZEBQiTOBoMrDkEDE
	 cpawH5lMsnKkWURnsMfMfMZCH916ujngAsfkR4td4kPZxR9L2bUhAUvITwxyXkGENTIfu
	 aC/aSjU+6GCZhtoFB5hsQKy34BHmj7AwrdO2gydC56UBHU3I8R0WON4z3O8eHvyCgmnl8
	 F0DzRt9Ip2d/gYPRONJaRM/6odzidFBYwus74hxY1OdKe4gEDeV2t/znR0fQtnysiHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IkgKe6eH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBFB606A31A;
	Thu, 10 Dec 2026 13:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IkgKe6eH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3B841F0092B;
	Thu, 10 Dec 2026 13:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911071;
	bh=hQK6Szfch+voLxB0Fl9LwwWJfwRa2K2YAepaMRxE2Yw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IkgKe6eH1jUc/oZcs/PZ3yHom5jvaOK0zmrHPbj01LrGkDJI59m7tTWf62kVFnSBk
	 JMpA2GCtPufJ7oZRdqd2gAREXmDaE10lHpkRK9zn1NN2fKndw7TqepUFHKXafpot7H
	 cRgxX3jaDn0T4d00wi4WhD45soT+JypNCN87ELg0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brad Fitzpatrick <bradfitz@tailscale.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 338/509] um: time-travel: dont use uninitialized fds from START ACK
Date: Thu, 10 Dec 2026 14:38:05 +0100
Message-ID: <20261210134032.307283296@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index b344a36b44eb1..0083a84140b56 100644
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



